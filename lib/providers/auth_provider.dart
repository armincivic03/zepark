import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/korisnik.dart';

class AuthNotifier extends Notifier<Korisnik?> {
  final _korisniciBox = Hive.box('korisniciBox');
  final _postavkeBox = Hive.box('postavkeBox');

  @override
  Korisnik? build() {
    final aktivniId = _postavkeBox.get('aktivniKorisnikId');
    if (aktivniId == null) return null;
    final data = _korisniciBox.get(aktivniId);
    if (data == null) return null;
    return Korisnik.fromMap(Map<dynamic, dynamic>.from(data));
  }

  // SHA-256 funkcija sa "soli" (salt) za dodatnu sigurnost
  String _hesiraj(String vrijednost) {
    final bytes = utf8.encode('zepark_zenica_salt_${vrijednost.trim().toUpperCase()}');
    return sha256.convert(bytes).toString();
  }

  // Registracija novog korisnika (vraća null ako je uspješno, ili poruku greške)
  String? registruj({
    required String ime,
    required String prezime,
    required String brojVozacke,
    required String pin,
  }) {
    final ociscenaVozacka = brojVozacke.trim().toUpperCase();
    final vozackaHash = _hesiraj(ociscenaVozacka);

    // Provjera duplikata u bazi preko heša
    final sviKorisnici = _korisniciBox.values
        .map((e) => Korisnik.fromMap(Map<dynamic, dynamic>.from(e)))
        .toList();

    final vecPostoji = sviKorisnici.any((k) => k.vozackaHash == vozackaHash);
    if (vecPostoji) {
      return 'Korisnik sa ovim brojem vozačke dozvole je već registrovan!';
    }

    final maskirana = '••••••${ociscenaVozacka.substring(ociscenaVozacka.length - 3)}';
    final noviKorisnik = Korisnik(
      id: const Uuid().v4(),
      ime: ime.trim(),
      prezime: prezime.trim(),
      vozackaHash: vozackaHash,
      vozackaMaskirana: maskirana,
      pinHash: _hesiraj(pin),
    );

    _korisniciBox.put(noviKorisnik.id, noviKorisnik.toMap());
    _postavkeBox.put('aktivniKorisnikId', noviKorisnik.id);
    state = noviKorisnik;
    return null;
  }

  // Prijava postojećeg korisnika
  String? prijaviSe({
    required String brojVozacke,
    required String pin,
  }) {
    final vozackaHash = _hesiraj(brojVozacke);
    final pinHash = _hesiraj(pin);

    final sviKorisnici = _korisniciBox.values
        .map((e) => Korisnik.fromMap(Map<dynamic, dynamic>.from(e)))
        .toList();

    for (final k in sviKorisnici) {
      if (k.vozackaHash == vozackaHash) {
        if (k.pinHash == pinHash) {
          _postavkeBox.put('aktivniKorisnikId', k.id);
          state = k;
          return null;
        } else {
          return 'Pogrešan sigurnosni PIN!';
        }
      }
    }
    return 'Nije pronađen nalog sa tim brojem vozačke dozvole.';
  }

  void odjaviSe() {
    _postavkeBox.delete('aktivniKorisnikId');
    state = null;
  }
}

final authProvider = NotifierProvider<AuthNotifier, Korisnik?>(AuthNotifier.new);