import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../data/zenica_zone_data.dart';
import '../models/parking_zona.dart';
import '../theme/app_theme.dart';
import 'spot_selection_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  String odabraniFilter = 'sve';
  final MapController _mapController = MapController();

  @override
  Widget build(BuildContext context) {
    final List<({ParkingZona zona, ParkingLokacija lokacija})> sveLokacije = [];
    for (final z in zenicaZone) {
      if (odabraniFilter == 'sve' || odabraniFilter == z.id) {
        for (final l in z.lokacije) {
          sveLokacije.add((zona: z, lokacija: l));
        }
      }
    }

    return Scaffold(
      body: Stack(
        children: [

          FlutterMap(
            mapController: _mapController,
            options: const MapOptions(
              initialCenter: LatLng(44.2017, 17.9065),
              initialZoom: 14.3,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.zepark',
              ),
              MarkerLayer(
                markers: sveLokacije.map((stavka) {
                  return Marker(
                    point: stavka.lokacija.koordinate,
                    width: 46,
                    height: 46,
                    child: GestureDetector(
                      onTap: () => _prikaziDetaljeLokacije(context, stavka.zona, stavka.lokacija),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.dark,
                          shape: BoxShape.circle,
                          border: Border.all(color: stavka.zona.boja, width: 3.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.25),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            'P',
                            style: TextStyle(
                              color: AppColors.lime,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),


          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_on, color: AppColors.dark, size: 18),
                        SizedBox(width: 6),
                        Text(
                          'Parking zone • Zenica',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 38,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _filterPilula('sve', 'Sve zone'),
                        const SizedBox(width: 8),
                        ...zenicaZone.map((z) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _filterPilula(z.id, z.naziv, tackaBoja: z.boja),
                        )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterPilula(String id, String naziv, {Color? tackaBoja}) {
    final aktivna = odabraniFilter == id;
    return GestureDetector(
      onTap: () => setState(() => odabraniFilter = id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: aktivna ? AppColors.dark : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
            ),
          ],
        ),
        child: Row(
          children: [
            if (tackaBoja != null) ...[
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: tackaBoja, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              naziv,
              style: TextStyle(
                color: aktivna ? Colors.white : AppColors.dark,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _prikaziDetaljeLokacije(
      BuildContext context,
      ParkingZona zona,
      ParkingLokacija lokacija,
      ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Zona i radno vrijeme
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    zona.naziv,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
                const Spacer(),
                Text(
                  'Radno vrijeme: ${zona.radnoVrijeme}',
                  style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Slika lokacije (sa fallback pozadinom ako slika još ne postoji)
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: SizedBox(
                height: 150,
                width: double.infinity,
                child: lokacija.slikaPutanja != null
                    ? Image.asset(
                  lokacija.slikaPutanja!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.dark,
                    child: const Center(
                      child: Icon(Icons.local_parking, color: AppColors.lime, size: 42),
                    ),
                  ),
                )
                    : Container(
                  color: AppColors.dark,
                  child: const Center(
                    child: Icon(Icons.local_parking, color: AppColors.lime, size: 42),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Naziv ulice
            Text(
              lokacija.nazivUlice,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Cijene
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        const Text('Satna karta',
                            style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(
                          '${zona.cijenaSat.toStringAsFixed(2)} KM',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        const Text('Dnevna karta',
                            style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(
                          '${zona.cijenaDan.toStringAsFixed(2)} KM',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Dugme za odabir mjesta
            SizedBox(
              width: double.infinity,
              height: 54,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.dark,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SpotSelectionScreen(
                        pocetnaZona: zona,
                        pocetnaLokacija: lokacija,
                      ),
                    ),
                  );
                },
                child: const Text(
                  'Odaberi slobodno mjesto',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  }
