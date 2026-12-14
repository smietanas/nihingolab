import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../components/kana_scroll_rail.dart';
import '../../data/kana.dart';

class KanaChartScreen extends StatefulWidget {
  const KanaChartScreen({super.key, required this.title, required this.groups});

  final String title;
  final List<KanaGroup> groups;

  @override
  State<KanaChartScreen> createState() => _KanaChartScreenState();
}

class _KanaChartScreenState extends State<KanaChartScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _text = Color(0xFF5C4632);

  final ScrollController _scrollController = ScrollController();
  late final List<GlobalKey> _sectionKeys = List<GlobalKey>.generate(
    widget.groups.length,
    (_) => GlobalKey(),
  );

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(int index) {
    final sectionContext = _sectionKeys[index].currentContext;
    if (sectionContext == null) {
      return;
    }

    Scrollable.ensureVisible(
      sectionContext,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      alignment: 0,
    );
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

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
                        'Znaki – ${widget.title}',
                        style: const TextStyle(
                          color: _accent,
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
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      controller: _scrollController,
                      padding: const EdgeInsets.fromLTRB(20, 8, 56, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (
                            var groupIndex = 0;
                            groupIndex < widget.groups.length;
                            groupIndex++
                          ) ...[
                            Padding(
                              key: _sectionKeys[groupIndex],
                              padding: const EdgeInsets.only(
                                top: 8,
                                bottom: 10,
                              ),
                              child: Text(
                                widget.groups[groupIndex].title,
                                style: const TextStyle(
                                  color: _accent,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            GridView.count(
                              crossAxisCount: 5,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              childAspectRatio: 0.85,
                              children: [
                                for (final entry
                                    in widget.groups[groupIndex].entries)
                                  _KanaCell(entry: entry),
                              ],
                            ),
                            const SizedBox(height: 16),
                          ],
                        ],
                      ),
                    ),
                    Positioned(
                      right: 8,
                      top: 0,
                      bottom: 0,
                      child: Align(
                        alignment: const Alignment(0, -0.8),
                        child: KanaScrollRail(
                          onBasic: () => _scrollToSection(0),
                          onVoiced: () => _scrollToSection(1),
                          onCombined: () => _scrollToSection(2),
                          onTop: _scrollToTop,
                        ),
                      ),
                    ),
                  ],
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

class _KanaCell extends StatelessWidget {
  const _KanaCell({required this.entry});

  final KanaEntry entry;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _KanaChartScreenState._border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            entry.character,
            style: const TextStyle(
              color: _KanaChartScreenState._accent,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            entry.romaji,
            style: const TextStyle(
              color: _KanaChartScreenState._text,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
