import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../data/zenica_zone_data.dart';
import '../models/parking_karta.dart';
import '../models/parking_zona.dart';
import '../models/vozilo.dart';
import '../providers/balans_provider.dart';
import '../providers/karte_provider.dart';
import '../providers/vozila_provider.dart';
import '../theme/app_theme.dart';

class SpotSelectionScreen extends ConsumerStatefulWidget {
  final ParkingZona pocetnaZona;
  final ParkingLokacija pocetnaLokacija;

  const SpotSelectionScreen({
    super.key,
    required this.pocetnaZona,
    required this.pocetnaLokacija,
  });

  @override
  ConsumerState<SpotSelectionScreen> createState() => _SpotSelectionScreenState();
}

class _SpotSelectionScreenState extends ConsumerState<SpotSelectionScreen> {
  late ParkingZona odabranaZona;
  late ParkingLokacija odabranaLokacija;
  int? odabranoMjesto;


  final Set<int> zauzetaMjesta = {124, 129, 130, 133};
  final List<int> svaMjesta = [123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134];

  @override
  void initState() {
    super.initState();
    odabranaZona = widget.pocetnaZona;
    odabranaLokacija = widget.pocetnaLokacija;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          odabranaLokacija.nazivUlice,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.dark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Zenica • Radno vrijeme ${odabranaZona.radnoVrijeme}',
                          style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: AppColors.background,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close, size: 20, color: AppColors.dark),
                    ),
                  ),
                ],
              ),
            ),


            SizedBox(
              height: 44,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: zenicaZone.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final zona = zenicaZone[index];
                  final jeOdabrana = zona.id == odabranaZona.id;
                  return ChoiceChip(
                    label: Text(zona.naziv),
                    selected: jeOdabrana,
                    showCheckmark: false,
                    selectedColor: AppColors.dark,
                    backgroundColor: AppColors.background,
                    labelStyle: TextStyle(
                      color: jeOdabrana ? Colors.white : AppColors.dark,
                      fontWeight: FontWeight.w600,
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    side: BorderSide.none,
                    onSelected: (_) {
                      setState(() {
                        odabranaZona = zona;
                        odabranaLokacija = zona.lokacije.first;
                        odabranoMjesto = null;
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 16),


            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 28,
                  childAspectRatio: 2.3,
                ),
                itemCount: svaMjesta.length,
                itemBuilder: (context, index) {
                  final broj = svaMjesta[index];
                  final jeZauzeto = zauzetaMjesta.contains(broj);
                  final jeSelektovano = odabranoMjesto == broj;

                  if (jeZauzeto) {
                    return _buildZauzetoAuto();
                  }

                  return GestureDetector(
                    onTap: () => setState(() => odabranoMjesto = broj),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      decoration: BoxDecoration(
                        color: jeSelektovano
                            ? AppColors.lime.withOpacity(0.25)
                            : AppColors.background,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: jeSelektovano ? const Color(0xFFB5D93B) : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$broj',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: AppColors.dark,
                            ),
                          ),
                          const Text(
                            'Slobodno',
                            style: TextStyle(fontSize: 11, color: AppColors.textGrey),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),


            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: GestureDetector(
                onTap: odabranoMjesto == null
                    ? () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Odaberite jedno slobodno parking mjesto!')),
                  );
                }
                    : () => _prikaziPotvrduRezervacije(context),
                child: Container(
                  height: 60,
                  padding: const EdgeInsets.only(left: 24, right: 6),
                  decoration: BoxDecoration(
                    color: odabranoMjesto == null ? Colors.grey.shade400 : AppColors.dark,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Nastavi',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 48,
                        height: 48,
                        decoration: const BoxDecoration(
                          color: AppColors.lime,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_forward, color: AppColors.dark),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildZauzetoAuto() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.lime,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Prednje i zadnje staklo
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 14,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              Container(
                width: 34,
                height: 30,
                decoration: BoxDecoration(
                  color: const Color(0xFFC5E84D),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              Container(
                width: 12,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  void _prikaziPotvrduRezervacije(BuildContext context) {
    final vozila = ref.read(vozilaProvider);
    if (vozila.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Prvo dodajte vozilo u tabu Garaža!')),
      );
      return;
    }

    Vozilo odabranoVozilo = vozila.first;
    int brojSati = 1;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          final ukupno = odabranaZona.cijenaSat * brojSati;

          return Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Naslov i X dugme
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Potvrda parkinga',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          odabranaLokacija.nazivUlice,
                          style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(ctx),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: AppColors.background,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close, size: 18),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Dvije sive kartice: Parking zona i Parking mjesto
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          children: [
                            const Text('Parking zona',
                                style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
                            const SizedBox(height: 6),
                            Text(
                              odabranaZona.naziv,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          children: [
                            const Text('Parking mjesto',
                                style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
                            const SizedBox(height: 6),
                            Text(
                              '$odabranoMjesto',
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Odabir vozila i trajanja
                const Text('Vozilo i trajanje',
                    style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<Vozilo>(
                            value: odabranoVozilo,
                            isExpanded: true,
                            items: vozila
                                .map((v) => DropdownMenuItem(
                              value: v,
                              child: Text(
                                '${v.naziv} (${v.registracija})',
                                overflow: TextOverflow.ellipsis,
                              ),
                            ))
                                .toList(),
                            onChanged: (val) {
                              if (val != null) setModalState(() => odabranoVozilo = val);
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: brojSati > 1 ? () => setModalState(() => brojSati--) : null,
                            icon: const Icon(Icons.remove, size: 18),
                          ),
                          Text('${brojSati}h', style: const TextStyle(fontWeight: FontWeight.bold)),
                          IconButton(
                            onPressed: brojSati < 8 ? () => setModalState(() => brojSati++) : null,
                            icon: const Icon(Icons.add, size: 18),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Donji red: Cijena lijevo + tamno dugme "Potvrdi" desno
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${ukupno.toStringAsFixed(2)} KM',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${odabranaZona.cijenaSat.toStringAsFixed(2)} KM / sat',
                          style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: SizedBox(
                        height: 56,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.dark,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                          ),
                          onPressed: () {
                            final vecAktivna = ref.read(karteProvider).any(
                                  (k) => k.voziloId == odabranoVozilo.id && k.jeAktivna,
                            );
                            if (vecAktivna) {
                              Navigator.pop(ctx);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Ovo vozilo već ima aktivnu kartu!')),
                              );
                              return;
                            }

                            final placeno =
                            ref.read(balansProvider.notifier).skiniSaRacuna(ukupno);
                            if (!placeno) {
                              Navigator.pop(ctx);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Nedovoljno sredstava na računu!')),
                              );
                              return;
                            }

                            final sad = DateTime.now();
                            final karta = ParkingKarta(
                              id: const Uuid().v4(),
                              voziloId: odabranoVozilo.id,
                              voziloNaziv: odabranoVozilo.naziv,
                              registracija: odabranoVozilo.registracija,
                              zonaId: odabranaZona.id,
                              zonaNaziv: odabranaZona.naziv,
                              ulica: '${odabranaLokacija.nazivUlice} (Mjesto #$odabranoMjesto)',
                              vrijemePocetka: sad,
                              vrijemeIsteka: sad.add(Duration(hours: brojSati)),
                              ukupnaCijena: ukupno,
                              jeDnevna: false,
                            );

                            ref.read(karteProvider.notifier).pokreniKartu(karta);
                            Navigator.pop(ctx); // Zatvori bottom sheet
                            Navigator.pop(context); // Vrati se na početni ekran
                          },
                          child: const Text(
                            'Potvrdi',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}