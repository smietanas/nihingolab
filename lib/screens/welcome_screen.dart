import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../components/app_guide.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _red = Color(0xFFC0392B);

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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final imageHeight = constraints.maxHeight / 2;

                return Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: imageHeight,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: Image.asset(
                          'assets/images/main_header.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                color: const Color(0xFFF3E2C6),
                                alignment: Alignment.center,
                                child: Icon(
                                  Icons.image_outlined,
                                  size: 56,
                                  color: Colors.brown.withValues(alpha: 0.35),
                                ),
                              ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 26,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF2B2118), Color(0xFF453226)],
                              ),
                              borderRadius: BorderRadius.circular(22),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.brown.withValues(alpha: 0.35),
                                  blurRadius: 18,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Nihongo',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 34,
                                      fontWeight: FontWeight.w800,
                                      fontFamily: 'serif',
                                      letterSpacing: 0.4,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'Lab',
                                    style: TextStyle(
                                      color: Color(0xFFE74C3C),
                                      fontSize: 34,
                                      fontWeight: FontWeight.w800,
                                      fontFamily: 'serif',
                                      letterSpacing: 0.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(width: 22, height: 2, color: _red),
                              const SizedBox(width: 10),
                              const Text(
                                '日本語ラボ',
                                style: TextStyle(
                                  color: _red,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 4,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(width: 22, height: 2, color: _red),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Twoja japońska baza wiedzy i ćwiczeń.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF5C4632),
                              fontSize: 15.5,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () async {
                          if (kReleaseMode && await AppGuide.shouldShow()) {
                            await AppGuide.markShown();
                            if (context.mounted) {
                              await AppGuide.show(context);
                            }
                          }
                          if (context.mounted) {
                            Navigator.of(context).pushReplacementNamed('/main');
                          }
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: _accent,
                          foregroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(62),
                          padding: const EdgeInsets.symmetric(vertical: 22),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                        child: const Text('Zaczynamy!'),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
