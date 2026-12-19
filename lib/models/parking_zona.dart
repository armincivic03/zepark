import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class ParkingLokacija{
  final String nazivUlice;
  final LatLng koordinate;
  final String? slikaPutanja;
  
  const ParkingLokacija({
    required this.nazivUlice,
    required this.koordinate,
    this.slikaPutanja,
  }); 
}

class ParkingZona {
  final String id;
  final String naziv;
  final double cijenaSat;
  final double cijenaDan;
  final String radnoVrijeme;
  final Color boja;
  final List<ParkingLokacija> lokacije;

  const ParkingZona({
    required this.id,
    required this.naziv,
    required this.cijenaSat,
    required this.cijenaDan,
    required this.radnoVrijeme,
    required this.boja,
    required this.lokacije,
  });

}