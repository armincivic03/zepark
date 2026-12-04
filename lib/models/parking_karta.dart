import 'package:flutter/cupertino.dart';

class ParkingKarta {
  final String id;
  final String voziloId;
  final String voziloNaziv;
  final String registracija;
  final String zonaId;
  final String zonaNaziv;
  final String ulica;
  final DateTime vrijemePocetka;
  final DateTime vrijemeIsteka;
  final double ukupnaCijena;
  final bool jeDnevna;

  const ParkingKarta({
    required this.id,
    required this.voziloId,
    required this.voziloNaziv,
    required this.registracija,
    required this.zonaId,
    required this.zonaNaziv,
    required this.ulica,
    required this.vrijemePocetka,
    required this.vrijemeIsteka,
    required this.ukupnaCijena,
    required this.jeDnevna,
  });

  bool get jeAktiva => DateTime.now().isBefore(vrijemeIsteka);

  ParkingKarta copyWith({
    DateTime? vrijemeIsteka,
    double? ukupnaCijena,
  }) {
    return ParkingKarta(
      id: id,
      voziloId: voziloId,
      voziloNaziv: voziloNaziv,
      registracija: registracija,
      zonaId: zonaId,
      zonaNaziv: zonaNaziv,
      ulica: ulica,
      vrijemePocetka: vrijemePocetka,
      vrijemeIsteka: vrijemeIsteka ?? this.vrijemeIsteka,
      ukupnaCijena: ukupnaCijena ?? this.ukupnaCijena,
      jeDnevna: jeDnevna,
    );

    Map<String, dynamic> toMap(){
      return{
        'id': id,
        'voziloId': voziloId,
        'voziloNaziv': voziloNaziv,
        'registracija': registracija,
        'zonaId': zonaId,
        'zonaNaziv': zonaNaziv,
        'ulica': ulica,
        'vrijemePocetka': vrijemePocetka.toIso8601String(),
        'vrijemeIsteka': vrijemeIsteka?.toIso8601String(),
        'ukupnaCijena': ukupnaCijena,
        'jeDnevna': jeDnevna,
      };
    }

    factory ParkingKarta.fromMap(Map<dynamic, dynamic> map){
      return ParkingKarta(
        id: map['id'],
        voziloId: map['voziloId'],
        voziloNaziv: map['voziloNaziv'],
        registracija: map['registracija'],
        zonaId: map['zonaId'],
        zonaNaziv: map['zonaNaziv'],
        ulica: map['ulica'],
        vrijemePocetka: DateTime.parse(map['vrijemePocetka']),
        vrijemeIsteka: DateTime.parse(map['vrijemeIsteka']),
        ukupnaCijena: (map['ukupnaCijena'] as num).toDouble(),
        jeDnevna: map['jeDnevna'],
      );
    }
  }
}