import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicijalizacija lokalne baze podataka
  await Hive.initFlutter();
  await Hive.openBox('vozilaBox');
  await Hive.openBox('karteBox');
  await Hive.openBox('postavkeBox');

  runApp(const ProviderScope(child: ZeParkApp()));
}

class ZeParkApp extends StatelessWidget {
  const ZeParkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZePark',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(child: Text('ZePark baza i Riverpod su spremni!')),
      ),
    );
  }
}