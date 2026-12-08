import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/parking_karta.dart';

class KarteNotifier extends Notifier<List<ParkingKarta>> {
  final _box = Hive.box('karteBox');

  @override
  List<ParkingKarta> build() {
    final lista = _box.values
        .map((e) => ParkingKarta.fromMap(Map<dynamic, dynamic>.from(e)))
        .toList();
    // Sortiraj od najnovije ka najstarijoj
    lista.sort((a, b) => b.vrijemePocetka.compareTo(a.vrijemePocetka));
    return lista;
  }

  // CREATE - pokretanje nove parking karte
  void pokreniKartu(ParkingKarta karta) {
    _box.put(karta.id, karta.toMap());
    state = [karta, ...state];
  }

  // UPDATE - produženje aktivne karte za +1 sat
  void produziKartu(String kartaId, double cijenaSata) {
    state = [
      for (final k in state)
        if (k.id == kartaId)
              () {
            final nova = k.copyWith(
              vrijemeIsteka: k.vrijemeIsteka.add(const Duration(hours: 1)),
              ukupnaCijena: k.ukupnaCijena + cijenaSata,
            );
            _box.put(nova.id, nova.toMap());
            return nova;
          }()
        else
          k
    ];
  }

  // UPDATE - prijevremeno zaustavljanje parkinga
  void zavrsiKartuOdmah(String kartaId) {
    state = [
      for (final k in state)
        if (k.id == kartaId)
              () {
            final nova = k.copyWith(vrijemeIsteka: DateTime.now());
            _box.put(nova.id, nova.toMap());
            return nova;
          }()
        else
          k
    ];
  }

  // DELETE - brisanje iz historije
  void obrisiKartu(String kartaId) {
    _box.delete(kartaId);
    state = state.where((k) => k.id != kartaId).toList();
  }
}

final karteProvider = NotifierProvider<KarteNotifier, List<ParkingKarta>>(KarteNotifier.new);