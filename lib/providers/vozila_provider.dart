import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/vozilo.dart';

class VozilaNotifier extends Notifier<List<Vozilo>> {
  final _box = Hive.box('vozilaBox');

  @override
  List<Vozilo> build() {
    return _box.values
        .map((e) => Vozilo.fromMap(Map<dynamic, dynamic>.from(e)))
        .toList();
  }

  // CREATE
  void dodajVozilo(Vozilo vozilo) {
    _box.put(vozilo.id, vozilo.toMap());
    state = [...state, vozilo];
  }

  // UPDATE
  void urediVozilo(Vozilo azurirano) {
    _box.put(azurirano.id, azurirano.toMap());
    state = [
      for (final v in state)
        if (v.id == azurirano.id) azurirano else v
    ];
  }

  // DELETE
  void obrisiVozilo(String id) {
    _box.delete(id);
    state = state.where((v) => v.id != id).toList();
  }
}

final vozilaProvider = NotifierProvider<VozilaNotifier, List<Vozilo>>(VozilaNotifier.new);