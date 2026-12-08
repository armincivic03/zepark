import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../models/parking_zona.dart';

const List<ParkingZona> zenicaZone = [
  ParkingZona(
    id: 'extra',
    naziv: 'Extra zona',
    cijenaSat: 1.50,
    cijenaDan: 8.00,
    radnoVrijeme: '07:00 - 22:00',
    boja: Colors.red,
    lokacije: [
      ParkingLokacija(
        nazivUlice: 'Trg Bosne i Hercegovine (Centar)',
        koordinate: LatLng(44.2017, 17.9040),
      ),
      ParkingLokacija(
        nazivUlice: 'Ulica Masarykova (kod Pozorišta)',
        koordinate: LatLng(44.2028, 17.9062),
      ),
      ParkingLokacija(
        nazivUlice: 'Školska ulica',
        koordinate: LatLng(44.2005, 17.9055),
      ),
    ],
  ),
  ParkingZona(
    id: 'zona_1',
    naziv: 'I zona (Žuta)',
    cijenaSat: 1.00,
    cijenaDan: 5.00,
    radnoVrijeme: '07:00 - 22:00',
    boja: Colors.orange,
    lokacije: [
      ParkingLokacija(
        nazivUlice: 'Bulevar Ezhera Arnautovića',
        koordinate: LatLng(44.2045, 17.9080),
      ),
      ParkingLokacija(
        nazivUlice: 'Kamberovića polje (Shopping centar)',
        koordinate: LatLng(44.2035, 17.9125),
      ),
      ParkingLokacija(
        nazivUlice: 'Ulica Maršala Tita (Lamela)',
        koordinate: LatLng(44.1992, 17.9088),
      ),
    ],
  ),
  ParkingZona(
    id: 'zona_2',
    naziv: 'II zona (Plava)',
    cijenaSat: 0.50,
    cijenaDan: 2.00,
    radnoVrijeme: '07:00 - 22:00',
    boja: Colors.blue,
    lokacije: [
      ParkingLokacija(
        nazivUlice: 'Crkvice (kod Kantonalne bolnice)',
        koordinate: LatLng(44.2090, 17.9210),
      ),
      ParkingLokacija(
        nazivUlice: 'Radakovo (glavna saobraćajnica)',
        koordinate: LatLng(44.1875, 17.9245),
      ),
      ParkingLokacija(
        nazivUlice: 'Jalija (uz rijeku Bosnu)',
        koordinate: LatLng(44.1965, 17.9115),
      ),
    ],
  ),
];