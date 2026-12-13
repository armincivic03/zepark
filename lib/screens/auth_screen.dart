import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  bool jeRegistracija = false;

  final _imeController = TextEditingController();
  final _prezimeController = TextEditingController();
  final _vozackaController = TextEditingController();
  final _pinController = TextEditingController();

  @override
  void dispose() {
    _imeController.dispose();
    _prezimeController.dispose();
    _vozackaController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  void _podnesiFormu() {
    if (!_formKey.currentState!.validate()) return;

    final authNotifier = ref.read(authProvider.notifier);
    String? greska;

    if (jeRegistracija) {
      greska = authNotifier.registruj(
        ime: _imeController.text,
        prezime: _prezimeController.text,
        brojVozacke: _vozackaController.text,
        pin: _pinController.text,
      );
    } else {
      greska = authNotifier.prijaviSe(
        brojVozacke: _vozackaController.text,
        pin: _pinController.text,
      );
    }

    if (greska != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(greska),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Zenički zeleno-žuti logo bedž
                Center(
                  child: Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      color: AppColors.dark,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.lime, width: 3),
                    ),
                    child: const Center(
                      child: Text(
                        'ZeP',
                        style: TextStyle(
                          color: AppColors.lime,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'ZePark Zenica',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.dark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  jeRegistracija
                      ? 'Kreirajte svoj verifikovani vozački nalog'
                      : 'Prijavite se brojem vozačke dozvole',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textGrey, fontSize: 14),
                ),
                const SizedBox(height: 24),

                // Prekidač Prijava / Registracija
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => jeRegistracija = false),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: !jeRegistracija ? AppColors.dark : Colors.transparent,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Center(
                              child: Text(
                                'Prijava',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: !jeRegistracija ? Colors.white : AppColors.dark,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => jeRegistracija = true),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: jeRegistracija ? AppColors.dark : Colors.transparent,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Center(
                              child: Text(
                                'Registracija',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: jeRegistracija ? Colors.white : AppColors.dark,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Bijela kartica sa formom
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        if (jeRegistracija) ...[
                          TextFormField(
                            controller: _imeController,
                            textCapitalization: TextCapitalization.words,
                            decoration: _inputDekoracija('Ime', Icons.person_outline),
                            validator: (val) => (val == null || val.trim().length < 2)
                                ? 'Unesite ispravno ime'
                                : null,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _prezimeController,
                            textCapitalization: TextCapitalization.words,
                            decoration: _inputDekoracija('Prezime', Icons.badge_outlined),
                            validator: (val) => (val == null || val.trim().length < 2)
                                ? 'Unesite ispravno prezime'
                                : null,
                          ),
                          const SizedBox(height: 12),
                        ],
                        TextFormField(
                          controller: _vozackaController,
                          textCapitalization: TextCapitalization.characters,
                          decoration: _inputDekoracija(
                            'Broj vozačke dozvole (9 znakova)',
                            Icons.credit_card_outlined,
                          ),
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return 'Unesite broj vozačke dozvole';
                            }
                            final regex = RegExp(r'^[A-Z0-9]{9}$');
                            if (!regex.hasMatch(val.trim().toUpperCase())) {
                              return 'BiH vozačka dozvola mora imati tačno 9 znakova';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _pinController,
                          obscureText: true,
                          keyboardType: TextInputType.number,
                          maxLength: 4,
                          decoration: _inputDekoracija(
                            'Sigurnosni PIN (4 broja)',
                            Icons.lock_outline,
                          ).copyWith(counterText: ''),
                          validator: (val) {
                            if (val == null || !RegExp(r'^[0-9]{4}$').hasMatch(val)) {
                              return 'Unesite tačno 4 broja za PIN';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Napomena o SHA-256 zaštiti podataka
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.verified_user, color: AppColors.dark, size: 18),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Broj vozačke dozvole se kriptografski hešira (SHA-256) radi zaštite privatnosti i sprečavanja duplih naloga.',
                                  style: TextStyle(fontSize: 11, color: AppColors.textGrey),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.dark,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(28),
                              ),
                            ),
                            onPressed: _podnesiFormu,
                            child: Text(
                              jeRegistracija ? 'Registruj se' : 'Prijavi se',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.lime,
                              ),
                            ),
                          ),
                        ),
                      ],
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

  InputDecoration _inputDekoracija(String label, IconData ikona) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(ikona, color: AppColors.dark, size: 20),
      filled: true,
      fillColor: AppColors.background,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    );
  }
}