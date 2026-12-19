import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../models/parking_zona.dart';
import '../theme/app_theme.dart';

const List<ParkingZona> zenicaZone = [
  // 1. EXTRA ZONA (Uži centar grada)
  ParkingZona(
    id: 'extra',
    naziv: 'Extra zona',
    cijenaSat: 1.50,
    cijenaDan: 8.00,
    radnoVrijeme: '07:00 - 22:00',
    boja: AppColors.dark,
    lokacije: [
      ParkingLokacija(
        nazivUlice: 'Trg Bosne i Hercegovine',
        koordinate: LatLng(44.2017, 17.9040),
        slikaPutanja: 'assets/images/trgbih.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Safvet-bega Bašagića',
        koordinate: LatLng(44.2032, 17.9035),
        slikaPutanja: 'assets/images/bnp.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Pozorište (BNP Zenica)',
        koordinate: LatLng(44.2028, 17.9062),
        slikaPutanja: 'assets/images/bnp.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Masarykova 1',
        koordinate: LatLng(44.2021, 17.9050),
        slikaPutanja: 'assets/images/masarykova.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Školska (Gradska biblioteka)',
        koordinate: LatLng(44.2005, 17.9055),
        slikaPutanja: 'assets/images/skolska.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Jevrejska ulica',
        koordinate: LatLng(44.2011, 17.9047),
        slikaPutanja: 'assets/images/jevrejska.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Muhameda Seida Serdarevića',
        koordinate: LatLng(44.2018, 17.9073),
        slikaPutanja: 'assets/images/seidaserdarevica.jpg',
      ),
    ],
  ),

  // 2. I ZONA (Žuta zona)
  ParkingZona(
    id: 'zona_1',
    naziv: 'I zona (Žuta)',
    cijenaSat: 1.00,
    cijenaDan: 4.00,
    radnoVrijeme: '07:00 - 22:00',
    boja: AppColors.yellow,
    lokacije: [
      ParkingLokacija(
        nazivUlice: 'Bulevar Kralja Tvrtka I',
        koordinate: LatLng(44.2041, 17.9058),
        slikaPutanja: 'assets/images/zeljeznicka.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Bulevar Kulina bana',
        koordinate: LatLng(44.2055, 17.9082),
        slikaPutanja: 'assets/images/stadion.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Bulevar Ezhera Arnautovića',
        koordinate: LatLng(44.2045, 17.9080),
        slikaPutanja: 'assets/images/jevrejska.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Kamberovića polje (Shopping centar)',
        koordinate: LatLng(44.2035, 17.9125),
        slikaPutanja: 'assets/images/soping.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Maršala Tita (Lamela)',
        koordinate: LatLng(44.1992, 17.9088),
        slikaPutanja: 'assets/images/lamela.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Stadion Bilino polje',
        koordinate: LatLng(44.2059, 17.9070),
        slikaPutanja: 'assets/images/stadion.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Armije RBiH',
        koordinate: LatLng(44.1998, 17.9065),
        slikaPutanja: 'assets/images/meokusnice.jpg',
      ),
      ParkingLokacija(
        nazivUlice: 'Talića brdo',
        koordinate: LatLng(44.2008, 17.9022),
        slikaPutanja: 'assets/images/talicabrdo.jpg',
      ),
    ],
  ),

  // 3. II ZONA (Zelena / Plava zona)
  ParkingZona(
    id: 'zona_2',
    naziv: 'II zona (Zelena)',
    cijenaSat: 0.50,
    cijenaDan: 2.00,
    radnoVrijeme: '07:00 - 22:00',
    boja: AppColors.lime,
    lokacije: [
      ParkingLokacija(
        nazivUlice: 'Crkvice (Kantonalna bolnica)',
        koordinate: LatLng(44.2090, 17.9210),
      ),
      ParkingLokacija(
        nazivUlice: 'Crkvice (Tržnica / Centar)',
        koordinate: LatLng(44.2068, 17.9201),
      ),
      ParkingLokacija(
        nazivUlice: 'Radakovo (glavna saobraćajnica)',
        koordinate: LatLng(44.1875, 17.9245),
      ),
      ParkingLokacija(
        nazivUlice: 'Jalija (uz rijeku Bosnu)',
        koordinate: LatLng(44.1965, 17.9115),
      ),
      ParkingLokacija(
        nazivUlice: 'Odmut',
        koordinate: LatLng(44.1978, 17.9128),
      ),
      ParkingLokacija(
        nazivUlice: 'Londža',
        koordinate: LatLng(44.2004, 17.9112),
      ),
      ParkingLokacija(
        nazivUlice: 'Blatuša (kod podvožnjaka)',
        koordinate: LatLng(44.2122, 17.8965),
      ),
      ParkingLokacija(
        nazivUlice: 'Mokušnice',
        koordinate: LatLng(44.1960, 17.9062),
      ),
      ParkingLokacija(
        nazivUlice: 'Nova Zenica',
        koordinate: LatLng(44.1912, 17.9160),
      ),
    ],
  ),
];