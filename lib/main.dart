import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'screens/garage_screen.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/map_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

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
      theme: buildZeParkTheme(),
      home: const GlavnaNavigacija(),
    );
  }
}

class GlavnaNavigacija extends StatefulWidget {
  const GlavnaNavigacija({super.key});

  @override
  State<GlavnaNavigacija> createState() => _GlavnaNavigacijaState();
}

class _GlavnaNavigacijaState extends State<GlavnaNavigacija> {
  int _trenutniIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ekrani = [
      HomeScreen(onOtvoriMapu: () => setState(() => _trenutniIndex = 1)),
      const MapScreen(),
      const HistoryScreen(),
      const Padding(
        padding: EdgeInsets.only(bottom: 85),
        child: GarageScreen(),
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: ekrani[_trenutniIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(48, 0, 48, 24),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: AppColors.dark,
            borderRadius: BorderRadius.circular(36),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.18),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _navIkona(0, Icons.home_outlined),
              _navIkona(1, Icons.map_outlined),
              _navIkona(2, Icons.receipt_long_outlined),
              _navIkona(3, Icons.directions_car_outlined),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navIkona(int index, IconData ikona) {
    final aktivna = _trenutniIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _trenutniIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: aktivna ? AppColors.lime : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          ikona,
          color: aktivna ? AppColors.dark : Colors.white70,
          size: 22,
        ),
      ),
    );
  }
}