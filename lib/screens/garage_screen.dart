import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/vozilo.dart';
import '../providers/vozila_provider.dart';
import '../theme/app_theme.dart';

class GarageScreen extends ConsumerWidget {
  const GarageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vozila = ref.watch(vozilaProvider);

    return SafeArea(
      child: Column(
        children: [
          // Gornji header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Moja garaža',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.dark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${vozila.length} registrovanih vozila',
                      style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => _prikaziFormuZaVozilo(context, ref),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.dark,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.add, color: AppColors.lime, size: 18),
                        SizedBox(width: 6),
                        Text(
                          'Dodaj vozilo',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Lista vozila ili prazan ekran
          Expanded(
            child: vozila.isEmpty
                ? Center(
              child: Container(
                margin: const EdgeInsets.all(24),
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        color: AppColors.lime,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.directions_car,
                        color: AppColors.dark,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Garaža je prazna',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.dark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Dodajte svoje vozilo kako biste mogli kupovati parking karte u Zenici.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textGrey, fontSize: 13),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.dark,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      onPressed: () => _prikaziFormuZaVozilo(context, ref),
                      child: const Text('Dodaj prvo vozilo'),
                    ),
                  ],
                ),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
              itemCount: vozila.length,
              itemBuilder: (context, index) {
                final vozilo = vozila[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      // Tamna ikonica auta sa limeta detaljem
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: AppColors.dark,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          _ikonaZaKategoriju(vozilo.kategorija),
                          color: AppColors.lime,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),

                      // Podaci o vozilu
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              vozilo.naziv,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppColors.dark,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.lime,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    vozilo.registracija,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      color: AppColors.dark,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    vozilo.kategorija,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: AppColors.textGrey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // UPDATE i DELETE dugmići
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Uredi vozilo',
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.background,
                            ),
                            icon: const Icon(Icons.edit_outlined, size: 19, color: AppColors.dark),
                            onPressed: () =>
                                _prikaziFormuZaVozilo(context, ref, postojece: vozilo),
                          ),
                          const SizedBox(width: 6),
                          IconButton(
                            tooltip: 'Obriši vozilo',
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.red.withOpacity(0.1),
                            ),
                            icon: const Icon(Icons.delete_outline, size: 19, color: Colors.red),
                            onPressed: () => _potvrdiBrisanje(context, ref, vozilo),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _ikonaZaKategoriju(String kategorija) {
    if (kategorija == 'Motocikl') return Icons.two_wheeler;
    if (kategorija == 'Dostavno vozilo') return Icons.local_shipping;
    return Icons.directions_car;
  }

  void _potvrdiBrisanje(BuildContext context, WidgetRef ref, Vozilo vozilo) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Brisanje vozila', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text(
          'Da li ste sigurni da želite obrisati "${vozilo.naziv}" (${vozilo.registracija})?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Odustani', style: TextStyle(color: AppColors.textGrey)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            onPressed: () {
              ref.read(vozilaProvider.notifier).obrisiVozilo(vozilo.id);
              Navigator.pop(ctx);
            },
            child: const Text('Obriši'),
          ),
        ],
      ),
    );
  }

  void _prikaziFormuZaVozilo(BuildContext context, WidgetRef ref, {Vozilo? postojece}) {
    final formKey = GlobalKey<FormState>();
    final nazivController = TextEditingController(text: postojece?.naziv ?? '');
    final regController = TextEditingController(text: postojece?.registracija ?? '');
    String odabranaKategorija = postojece?.kategorija ?? 'Putničko vozilo';

    final kategorije = ['Putničko vozilo', 'Dostavno vozilo', 'Motocikl'];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
            left: 24,
            right: 24,
            top: 24,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      postojece == null ? 'Novo vozilo' : 'Uredi vozilo',
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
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
                const SizedBox(height: 18),
                TextFormField(
                  controller: nazivController,
                  decoration: InputDecoration(
                    labelText: 'Naziv vozila (npr. Moj Golf 7)',
                    filled: true,
                    fillColor: AppColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'Unesite naziv vozila';
                    }
                    if (val.trim().length < 2) {
                      return 'Naziv mora imati barem 2 slova';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: regController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                    labelText: 'Registarske tablice (npr. A12-K-345)',
                    filled: true,
                    fillColor: AppColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'Unesite registarske oznake';
                    }
                    final bihRegex = RegExp(r'^[A-Z0-9]{3}-[A-Z]-[0-9]{3}$');
                    if (!bihRegex.hasMatch(val.trim().toUpperCase())) {
                      return 'Format mora biti npr. A12-K-345';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: odabranaKategorija,
                  decoration: InputDecoration(
                    labelText: 'Kategorija vozila',
                    filled: true,
                    fillColor: AppColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items: kategorije
                      .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => odabranaKategorija = val);
                  },
                ),
                const SizedBox(height: 22),
                SizedBox(
                  height: 54,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.dark,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        final naziv = nazivController.text.trim();
                        final reg = regController.text.trim().toUpperCase();

                        if (postojece == null) {
                          final novo = Vozilo(
                            id: const Uuid().v4(),
                            naziv: naziv,
                            registracija: reg,
                            kategorija: odabranaKategorija,
                          );
                          ref.read(vozilaProvider.notifier).dodajVozilo(novo);
                        } else {
                          final azurirano = postojece.copyWith(
                            naziv: naziv,
                            registracija: reg,
                            kategorija: odabranaKategorija,
                          );
                          ref.read(vozilaProvider.notifier).urediVozilo(azurirano);
                        }
                        Navigator.pop(ctx);
                      }
                    },
                    child: Text(
                      postojece == null ? 'Spasi vozilo' : 'Sačuvaj izmjene',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}