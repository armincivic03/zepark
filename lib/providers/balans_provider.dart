import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

class BalansNotifier extends Notifier<double> {
  final _box = Hive.box('postavkeBox');

  @override
  double build() {
    // Početno stanje 20.00 KM ako korisnik prvi put ulazi
    return (_box.get('balans', defaultValue: 20.0) as num).toDouble();
  }

  bool skiniSaRacuna(double iznos) {
    if (state < iznos) return false;
    state = double.parse((state - iznos).toStringAsFixed(2));
    _box.put('balans', state);
    return true;
  }

  void dopuniRacun(double iznos) {
    state = double.parse((state + iznos).toStringAsFixed(2));
    _box.put('balans', state);
  }
}

final balansProvider = NotifierProvider<BalansNotifier, double>(BalansNotifier.new);