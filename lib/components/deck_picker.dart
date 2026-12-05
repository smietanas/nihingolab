import 'package:flutter/material.dart';

import '../models/flashcard.dart';
import '../theme/app_theme.dart';

class DeckPicker extends StatelessWidget {
  const DeckPicker({
    super.key,
    required this.decks,
    required this.selectedId,
    required this.onSelected,
    this.includeAll = false,
    this.counts = const <String, int>{},
    this.tooltip = 'Wybierz talię',
    this.sheetTitle = 'Wybierz talię',
    this.sheetHint = 'Wybierz zestaw słówek do nauki lub edycji.',
    this.allLabel = 'Wszystkie talie',
  });

  static const String allDecksId = '__all__';

  final List<FlashcardDeck> decks;
  final String selectedId;
  final ValueChanged<String> onSelected;
  final bool includeAll;
  final Map<String, int> counts;
  final String tooltip;
  final String sheetTitle;
  final String sheetHint;
  final String allLabel;

  String get _label {
    if (selectedId == allDecksId) {
      return allLabel;
    }
    for (final deck in decks) {
      if (deck.id == selectedId) {
        return deck.name;
      }
    }
    return 'Domyślna';
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openSheet(context),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.layers_outlined,
                  color: AppColors.accent,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _label,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Icon(
                  Icons.expand_more_rounded,
                  color: AppColors.accent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openSheet(BuildContext context) async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      builder: (sheetContext) {
        final entries = <({String id, String label})>[
          if (includeAll) (id: allDecksId, label: allLabel),
          for (final deck in decks) (id: deck.id, label: deck.name),
        ];
        final allCount = counts.values.fold<int>(0, (sum, value) => sum + value);

        return SafeArea(
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.cream,
              borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
            ),
            padding: EdgeInsets.fromLTRB(
              24,
              12,
              24,
              24 + MediaQuery.viewInsetsOf(sheetContext).bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  sheetTitle,
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sheetHint,
                  style: const TextStyle(color: AppColors.text, fontSize: 13),
                ),
                const SizedBox(height: 16),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: entries.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      final isSelected = entry.id == selectedId;
                      final count = entry.id == allDecksId
                          ? allCount
                          : counts[entry.id] ?? 0;

                      return Material(
                        color: isSelected
                            ? AppColors.creamDark
                            : Colors.white.withValues(alpha: 0.94),
                        borderRadius: BorderRadius.circular(18),
                        child: InkWell(
                          onTap: () => Navigator.of(sheetContext).pop(entry.id),
                          borderRadius: BorderRadius.circular(18),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.accent
                                    : AppColors.border,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  isSelected
                                      ? Icons.check_circle_rounded
                                      : Icons.layers_outlined,
                                  color: AppColors.accent,
                                  size: 22,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    entry.label,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: AppColors.accent,
                                      fontSize: 15,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '$count kart',
                                  style: const TextStyle(
                                    color: AppColors.text,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (selected != null && context.mounted) {
      onSelected(selected);
    }
  }
}
