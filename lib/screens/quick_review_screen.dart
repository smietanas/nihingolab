import 'package:flutter/material.dart';

import '../components/bottom_menu.dart';
import '../components/responsive_grid.dart';
import '../components/square_category_tile.dart';
import '../data/pin_library.dart';
import '../theme/app_theme.dart';
import 'lesson_resolver.dart';

class QuickReviewScreen extends StatelessWidget {
  const QuickReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final library = PinLibrary.instance;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Container(
        decoration: const BoxDecoration(gradient: AppGradients.cream),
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
                      color: AppColors.accent,
                      tooltip: 'Wróć',
                    ),
                    const SizedBox(width: 4),
                    const Expanded(
                      child: Text(
                        'Szybka powtórka',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: library,
                  builder: (context, _) {
                    final pins = library.items;
                    if (pins.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            'Nie przypięto jeszcze żadnych lekcji.\n'
                            'Otwórz lekcję i kliknij ikonę pinezki, aby '
                            'dodać ją do szybkiej powtórki.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 15,
                              height: 1.55,
                            ),
                          ),
                        ),
                      );
                    }

                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      child: ResponsiveCategoryGrid(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1,
                        children: [
                          for (final pin in pins)
                            Stack(
                              children: [
                                SquareCategoryTile(
                                  label: pin.title,
                                  icon: Icons.menu_book_rounded,
                                  onPressed: () {
                                    final screen = lessonScreenForId(pin.id);
                                    if (screen == null) {
                                      return;
                                    }
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => screen,
                                      ),
                                    );
                                  },
                                ),
                                Positioned(
                                  top: 2,
                                  right: 2,
                                  child: IconButton(
                                    onPressed: () async {
                                      final confirmed = await showDialog<bool>(
                                        context: context,
                                        builder: (dialogContext) => AlertDialog(
                                          title: const Text('Odepiąć kartę?'),
                                          content: Text(
                                            '„${pin.title}” zostanie usunięta '
                                            'ze szybkiej powtórki. Sama '
                                            'lekcja pozostanie w katalogu.',
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.of(
                                                dialogContext,
                                              ).pop(false),
                                              child: const Text('Anuluj'),
                                            ),
                                            FilledButton(
                                              onPressed: () => Navigator.of(
                                                dialogContext,
                                              ).pop(true),
                                              child: const Text('Odepnij'),
                                            ),
                                          ],
                                        ),
                                      );
                                      if (confirmed == true) {
                                        library.remove(pin.id);
                                      }
                                    },
                                    icon: const Icon(
                                      Icons.push_pin,
                                      size: 18,
                                    ),
                                    color: AppColors.accent,
                                    tooltip: 'Odepnij',
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }
}
