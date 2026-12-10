import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/karte_provider.dart';
import '../providers/vozila_provider.dart';
import '../theme/app_theme.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  String odabranoVoziloId = 'sva';

  @override
  Widget build(BuildContext context) {
    final sveKarte = ref.watch(karteProvider);
    final vozila = ref.watch(vozilaProvider);

    final filtriraneKarte = odabranoVoziloId == 'sva'
        ? sveKarte
        : sveKarte.where((k) => k.voziloId == odabranoVoziloId).toList();

    final ukupnoPotroseno = filtriraneKarte.fold<double>(
      0.0,
          (sum, k) => sum + k.ukupnaCijena,
    );

    final formatDatuma = DateFormat('dd.MM.yyyy • HH:mm');

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        children: [
          const Text(
            'Historija i troškovi',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.dark),
          ),
          const SizedBox(height: 16),

          // Tamna kartica sa statistikom troškova
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.dark,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ukupni troškovi parkinga',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${ukupnoPotroseno.toStringAsFixed(2)} KM',
                      style: const TextStyle(
                        color: AppColors.lime,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${filtriraneKarte.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Karata',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Filter po vozilu
          if (vozila.isNotEmpty) ...[
            SizedBox(
              height: 38,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _voziloPilula('sva', 'Sva vozila'),
                  const SizedBox(width: 8),
                  ...vozila.map((v) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _voziloPilula(v.id, '${v.naziv} (${v.registracija})'),
                  )),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          if (filtriraneKarte.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Text(
                  'Nema zabilježenih parking karata.',
                  style: TextStyle(color: AppColors.textGrey),
                ),
              ),
            )
          else
            ...filtriraneKarte.map((karta) {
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
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: karta.jeAktivna ? AppColors.lime : AppColors.background,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.receipt_long, color: AppColors.dark),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            karta.ulica,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${karta.voziloNaziv} • ${karta.zonaNaziv}',
                            style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            formatDatuma.format(karta.vrijemePocetka),
                            style: const TextStyle(color: AppColors.textGrey, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${karta.ukupnaCijena.toStringAsFixed(2)} KM',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        if (!karta.jeAktivna)
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                            onPressed: () {
                              ref.read(karteProvider.notifier).obrisiKartu(karta.id);
                            },
                          ),
                      ],
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _voziloPilula(String id, String tekst) {
    final selektovana = odabranoVoziloId == id;
    return GestureDetector(
      onTap: () => setState(() => odabranoVoziloId = id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selektovana ? AppColors.dark : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          tekst,
          style: TextStyle(
            color: selektovana ? Colors.white : AppColors.dark,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}