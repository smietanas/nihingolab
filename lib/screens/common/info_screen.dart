import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';

const String appInfoText =
    'NihingoLab to aplikacja do nauki języka japońskiego.\n\n'
    'Znajdziesz tu lekcje gramatyki, partykuły, przykłady zdań z furiganą '
    'oraz powtórki sprawdzające wiedzę.\n\n'
    'Wersja 1.0.0';

const String authorInfoText =
    'Twórca aplikacji: [imię i nazwisko]\n\n'
    'Tutaj pojawią się informacje o autorze — krótkie bio, kontakt i linki.';

class InfoScreen extends StatelessWidget {
  const InfoScreen({
    super.key,
    required this.title,
    required this.body,
    this.menuIndex = 0,
  });

  final String title;
  final String body;
  final int menuIndex;

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF4),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBF4), Color(0xFFF3E2C6)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 24, 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                      color: _accent,
                      tooltip: 'Wróć',
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: _accent,
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(28, 16, 28, 32),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFFE6CFA8)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.brown.withValues(alpha: 0.1),
                          blurRadius: 14,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      body,
                      style: const TextStyle(
                        color: _text,
                        fontSize: 15.5,
                        height: 1.65,
                      ),
                    ),
                  ),
                ),
              ),
              BottomMenu(initialIndex: menuIndex),
            ],
          ),
        ),
      ),
    );
  }
}
