import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/zenica_zone_data.dart';
import '../models/parking_zona.dart';
import '../providers/balans_provider.dart';
import '../providers/karte_provider.dart';
import '../theme/app_theme.dart';
import 'spot_selection_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  final VoidCallback onOtvoriMapu;

  const HomeScreen({super.key, required this.onOtvoriMapu});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String odabraniFilter = 'sve';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatirajVrijeme(DateTime istek) {
    final diff = istek.difference(DateTime.now());
    if (diff.isNegative) return 'Isteklo';
    final h = diff.inHours.toString().padLeft(2, '0');
    final m = (diff.inMinutes % 60).toString().padLeft(2, '0');
    final s = (diff.inSeconds % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final balans = ref.watch(balansProvider);
    final sveKarte = ref.watch(karteProvider);
    final aktivneKarte = sveKarte.where((k) => k.jeAktivna).toList();

    final List<({ParkingZona zona, ParkingLokacija lokacija, int slobodno})> prikazLokacija = [];
    int brojac = 24;
    for (final z in zenicaZone) {
      if (odabraniFilter == 'sve' || odabraniFilter == z.id) {
        for (final l in z.lokacije) {
          prikazLokacija.add((zona: z, lokacija: l, slobodno: brojac));
          brojac = (brojac - 5).clamp(4, 30);
        }
      }
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        children: [
          // Gornji red: Naslov + Novčanik (očišćen bez dugmeta za mapu)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Parking u Zenici',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.dark),
              ),
              GestureDetector(
                onTap: () {
                  ref.read(balansProvider.notifier).dopuniRacun(10.0);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Novčanik dopunjen za +10.00 KM')),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${balans.toStringAsFixed(2)} KM',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Filter pilule za zone
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildFilterPilula('sve', 'Sve zone'),
                const SizedBox(width: 8),
                ...zenicaZone.map((z) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _buildFilterPilula(z.id, z.naziv),
                )),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Horizontalne kartice parkirališta sa slikama
          SizedBox(
            height: 220,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: prikazLokacija.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final stavka = prikazLokacija[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SpotSelectionScreen(
                          pocetnaZona: stavka.zona,
                          pocetnaLokacija: stavka.lokacija,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 210,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Slika lokacije sa tamnim gradijentom i značkom slobodnih mjesta
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: SizedBox(
                            height: 100,
                            width: double.infinity,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                if (stavka.lokacija.slikaPutanja != null)
                                  Image.asset(
                                    stavka.lokacija.slikaPutanja!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => _fallbackPozadina(),
                                  )
                                else
                                  _fallbackPozadina(),
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        Colors.black.withOpacity(0.55),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 8,
                                  bottom: 8,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.lime,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '${stavka.slobodno} slobodnih mjesta',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.dark,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          stavka.lokacija.nazivUlice,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          stavka.zona.naziv,
                          style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
                        ),
                        const Spacer(),
                        Text(
                          '${stavka.zona.cijenaSat.toStringAsFixed(2)} KM/sat',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // Sekcija aktivnih / nedavnih parkinga
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                aktivneKarte.isNotEmpty ? 'Aktivni parking' : 'Nedavni parkinzi',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              if (aktivneKarte.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('Uživo', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 12),

          if (sveKarte.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Odaberite parkiralište iznad da rezervišete svoje prvo mjesto u Zenici.',
                style: TextStyle(color: AppColors.textGrey),
              ),
            )
          else
            ...sveKarte.take(4).map((karta) {
              final aktivna = karta.jeAktivna;
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: aktivna ? AppColors.dark : AppColors.background,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.directions_car,
                        color: aktivna ? AppColors.lime : AppColors.textGrey,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            karta.ulica,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${karta.voziloNaziv} • ${karta.registracija}',
                            style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: aktivna ? AppColors.lime : AppColors.background,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              aktivna
                                  ? 'Preostalo: ${_formatirajVrijeme(karta.vrijemeIsteka)}'
                                  : 'Završeno',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (aktivna)
                      IconButton(
                        tooltip: 'Produži +1h',
                        style: IconButton.styleFrom(backgroundColor: AppColors.background),
                        onPressed: () {
                          final zona = zenicaZone.firstWhere((z) => z.id == karta.zonaId);
                          if (ref.read(balansProvider.notifier).skiniSaRacuna(zona.cijenaSat)) {
                            ref.read(karteProvider.notifier).produziKartu(karta.id, zona.cijenaSat);
                          }
                        },
                        icon: const Icon(Icons.more_time, color: AppColors.dark),
                      ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _fallbackPozadina() {
    return Container(
      color: AppColors.dark,
      child: Center(
        child: Icon(
          Icons.local_parking,
          color: Colors.white.withOpacity(0.25),
          size: 38,
        ),
      ),
    );
  }

  Widget _buildFilterPilula(String id, String tekst) {
    final selektovan = odabraniFilter == id;
    return GestureDetector(
      onTap: () => setState(() => odabraniFilter = id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selektovan ? AppColors.dark : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          tekst,
          style: TextStyle(
            color: selektovan ? Colors.white : AppColors.dark,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }}