import 'package:flutter/material.dart';

import '../models/lesson.dart';
import '../theme/app_theme.dart';
import 'particle_text.dart';

const Color _nestedAccent = AppColors.accent;
const Color _nestedBorder = AppColors.border;
const Color _nestedText = AppColors.text;
const Color _nestedBackground = AppColors.creamDark;

class ExpandableInfoButton extends StatelessWidget {
  const ExpandableInfoButton({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.details,
    required this.expanded,
    required this.onTap,
    this.connectionsTitle,
    this.connectionGroups = const [],
    this.particleDetails = const [],
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String details;
  final bool expanded;
  final VoidCallback onTap;
  final String? connectionsTitle;
  final List<ConnectionGroup> connectionGroups;
  final List<ParticleDetail> particleDetails;

  static const Color _accent = AppColors.accent;
  static const Color _border = AppColors.border;
  static const Color _text = AppColors.text;
  static const Color _iconBackground = AppColors.creamDark;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(24);

    return Material(
      color: Colors.white.withValues(alpha: 0.9),
      elevation: 3,
      shadowColor: Colors.brown.withValues(alpha: 0.2),
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(color: _border, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: _iconBackground,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: _accent, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ParticleText(
                          text: title,
                          style: const TextStyle(
                            color: _accent,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: _text,
                            fontSize: 13.5,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: _accent,
                    ),
                  ),
                ],
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeInOut,
                child: expanded
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 14),
                          const Divider(height: 1, thickness: 1, color: _border),
                          const SizedBox(height: 14),
                          if (particleDetails.isNotEmpty)
                            _ParticleDetailsView(details: particleDetails)
                          else
                            ParticleText(
                              text: details,
                              style: const TextStyle(
                                color: _text,
                                fontSize: 14.5,
                                height: 1.6,
                              ),
                            ),
                          if (connectionsTitle != null &&
                              connectionGroups.isNotEmpty) ...[
                            const SizedBox(height: 14),
                            _ConnectionsList(
                              title: connectionsTitle!,
                              groups: connectionGroups,
                            ),
                          ],
                        ],
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class _ParticleDetailsView extends StatelessWidget {
  const _ParticleDetailsView({required this.details});

  final List<ParticleDetail> details;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final block in details) ...[
          if (block is ParticleTextDetail)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ParticleText(
                text: block.text,
                style: const TextStyle(
                  color: _nestedText,
                  fontSize: 14.5,
                  height: 1.6,
                ),
              ),
            ),
          if (block is ParticleSubtitleDetail)
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 8, 0, 4),
              child: Text(
                block.text,
                style: const TextStyle(
                  color: _nestedAccent,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  height: 1.4,
                ),
              ),
            ),
          if (block is ParticleExamplesDetail)
            _ParticleExampleTable(examples: block.examples),
        ],
      ],
    );
  }
}

class _ParticleExampleTable extends StatelessWidget {
  const _ParticleExampleTable({required this.examples});

  final List<ParticleExample> examples;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: _nestedBackground.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _nestedBorder),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Table(
          columnWidths: const {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(1),
          },
          children: [
            for (var index = 0; index < examples.length; index++)
              TableRow(
                decoration: BoxDecoration(
                  color: index.isEven
                      ? Colors.white.withValues(alpha: 0.55)
                      : Colors.transparent,
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 8, 6, 8),
                    child: ParticleText(
                      text: examples[index].japanese,
                      style: const TextStyle(
                        color: _nestedAccent,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(6, 8, 10, 8),
                    child: Text(
                      examples[index].translation,
                      style: const TextStyle(
                        color: _nestedText,
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ConnectionsList extends StatefulWidget {
  const _ConnectionsList({required this.title, required this.groups});

  final String title;
  final List<ConnectionGroup> groups;

  @override
  State<_ConnectionsList> createState() => _ConnectionsListState();
}

class _ConnectionsListState extends State<_ConnectionsList> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: _nestedBackground,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _nestedBorder),
            ),
            child: Row(
              children: [
                Icon(
                  _expanded
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  color: _nestedAccent,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: _nestedAccent,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'łączy się z niektórymi czasownikami, rzeczownikami '
                        'i gramatykami. Rozwiń, żeby sprawdzić.',
                        style: const TextStyle(
                          color: Color(0xFF7B1FA2),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_expanded) ...[
          const SizedBox(height: 12),
          for (final group in widget.groups) ...[
            Text(
              group.title,
              style: const TextStyle(
                color: _nestedAccent,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Table(
              columnWidths: const {
                0: FixedColumnWidth(112),
                1: FixedColumnWidth(128),
                2: FlexColumnWidth(1),
              },
              children: [
                for (final row in group.rows)
                  TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          row.japanese,
                          style: const TextStyle(
                            color: _nestedAccent,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          row.romaji,
                          style: const TextStyle(
                            color: Color(0xFF7B1FA2),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          row.meaning,
                          style: const TextStyle(
                            color: _nestedText,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 12),
          ],
        ],
      ],
    );
  }
}