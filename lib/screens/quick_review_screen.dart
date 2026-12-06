import 'package:flutter/material.dart';

import '../components/bottom_menu.dart';
import '../components/app_guide.dart';
import '../components/flip_category_tile.dart';
import '../components/responsive_grid.dart';
import '../data/pin_card_labels.dart';
import '../data/pin_library.dart';
import '../data/review_groups_library.dart';
import '../theme/app_theme.dart';
import 'lesson_resolver.dart';

const Color _jpColor = Color(0xFF7B1FA2);

class QuickReviewScreen extends StatelessWidget {
  const QuickReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                    IconButton(
                      onPressed: () => AppGuide.show(context, initialPage: 2),
                      icon: const Icon(Icons.help_outline_rounded),
                      color: AppColors.accent,
                      tooltip: 'Jak działa powtórka?',
                    ),
                    IconButton(
                      onPressed: () => _createGroup(context),
                      icon: const Icon(Icons.create_new_folder_rounded),
                      color: AppColors.accent,
                      tooltip: 'Nowa grupa',
                    ),
                  ],
                ),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: PinLibrary.instance,
                  builder: (context, _) => AnimatedBuilder(
                    animation: ReviewGroupsLibrary.instance,
                    builder: (context, _) {
                      final pins = PinLibrary.instance.items;
                      final groups = ReviewGroupsLibrary.instance.items;
                      final visiblePins = pins
                          .where(
                            (pin) => ReviewGroupsLibrary.instance.groupFor(
                              pin.id,
                            ) == null,
                          )
                          .toList();

                      if (visiblePins.isEmpty && groups.isEmpty) {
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (groups.isNotEmpty) ...[
                              const Text(
                                'Grupy',
                                style: TextStyle(
                                  color: AppColors.accent,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 10),
                              ResponsiveCategoryGrid(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                mainAxisSpacing: 16,
                                crossAxisSpacing: 16,
                                childAspectRatio: 1,
                                children: [
                                  for (final group in groups)
                                    _groupTile(context, group),
                                ],
                              ),
                              const SizedBox(height: 18),
                            ],
                            if (visiblePins.isNotEmpty) ...[
                              const Text(
                                'Przypięte lekcje',
                                style: TextStyle(
                                  color: AppColors.accent,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Kliknij ikonę, aby zobaczyć japońską stronę '
                                'karty. Przeciągnij kartę na grupę, aby '
                                'przenieść ją do środka — wtedy zniknie '
                                'z tej listy.',
                                style: TextStyle(
                                  color: AppColors.text,
                                  fontSize: 12,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 10),
                              ResponsiveCategoryGrid(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                mainAxisSpacing: 16,
                                crossAxisSpacing: 16,
                                childAspectRatio: 1,
                                children: [
                                  for (final pin in visiblePins)
                                    _pinTile(context, pin),
                                ],
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              const BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _groupTile(BuildContext context, ReviewGroup group) {
    return DragTarget<PinnedLesson>(
      onAcceptWithDetails: (details) {
        ReviewGroupsLibrary.instance.movePinned(
          group.id,
          details.data.id,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Przeniesiono do „${group.name}”'),
          ),
        );
      },
      builder: (context, candidates, rejected) {
        final active = candidates.isNotEmpty;
        final borderRadius = BorderRadius.circular(22);

        return Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: borderRadius,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => GroupDetailScreen(group: group),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: active
                    ? AppColors.accent.withValues(alpha: 0.12)
                    : Colors.white.withValues(alpha: 0.9),
                borderRadius: borderRadius,
                border: Border.all(
                  color: active
                      ? AppColors.accent
                      : AppColors.border.withValues(alpha: 0.8),
                  width: active ? 2 : 1.5,
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final tileWidth = constraints.maxWidth;
                        final fontSize = (tileWidth / 9)
                            .clamp(12.5, 18.0)
                            .toDouble();
                        final iconSize = (tileWidth / 5)
                            .clamp(22.0, 34.0)
                            .toDouble();

                        return FittedBox(
                          fit: BoxFit.scaleDown,
                          child: SizedBox(
                            width: tileWidth - 16,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: iconSize,
                                  height: iconSize,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: AppColors.creamDark,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.folder_rounded,
                                    color: active
                                        ? AppColors.accent
                                        : _jpColor,
                                    size: iconSize / 2,
                                  ),
                                ),
                                SizedBox(height: iconSize / 5),
                                Text(
                                  group.name,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  style: TextStyle(
                                    color: AppColors.accent,
                                    fontSize: fontSize,
                                    fontWeight: FontWeight.w700,
                                    height: 1.25,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${group.pinnedIds.length} lekcji',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: AppColors.text,
                                    fontSize: 10.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      onPressed: () => _deleteGroup(context, group),
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
                      color: AppColors.accent,
                      tooltip: 'Usuń grupę',
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _pinTile(BuildContext context, PinnedLesson pin) {
    final label = pinFrontTitle(pin.title);
    final tile = Stack(
      children: [
        FlipCategoryTile(
          label: label,
          icon: Icons.menu_book_rounded,
          maxLines: 3,
          back: Text(
            pinJapaneseBack(pin),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _jpColor,
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              height: 1.5,
            ),
          ),
          onPressed: () {
            final screen = lessonScreenForId(pin.id);
            if (screen == null) return;
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => screen),
            );
          },
        ),
        Positioned(
          top: 2,
          right: 2,
          child: IconButton(
            onPressed: () => _unpin(context, pin),
            icon: const Icon(Icons.push_pin, size: 18),
            color: AppColors.accent,
            tooltip: 'Odepnij',
          ),
        ),
      ],
    );

    return Draggable<PinnedLesson>(
      data: pin,
      feedback: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
      childWhenDragging: Opacity(opacity: 0.35, child: tile),
      child: tile,
    );
  }

  Future<void> _createGroup(BuildContext context) async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Nowa grupa powtórek'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Nazwa grupy',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Anuluj'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(controller.text),
            child: const Text('Utwórz'),
          ),
        ],
      ),
    );
    if (name != null && name.trim().isNotEmpty) {
      ReviewGroupsLibrary.instance.add(name);
    }
  }

  Future<void> _deleteGroup(BuildContext context, ReviewGroup group) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Usunąć grupę?'),
        content: Text(
          'Grupa „${group.name}” zostanie usunięta. Przypięte lekcje '
          'pozostaną w szybkiej powtórce.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Anuluj'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Usuń'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      ReviewGroupsLibrary.instance.remove(group.id);
    }
  }

  Future<void> _unpin(BuildContext context, PinnedLesson pin) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Odepiąć kartę?'),
        content: Text(
          '„${pin.title}” zostanie usunięta ze szybkiej powtórki '
          'i ze wszystkich grup. Sama lekcja pozostanie w katalogu.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Anuluj'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Odepnij'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      PinLibrary.instance.remove(pin.id);
      ReviewGroupsLibrary.instance.removePinned(pin.id);
    }
  }
}

class GroupDetailScreen extends StatelessWidget {
  const GroupDetailScreen({super.key, required this.group});

  final ReviewGroup group;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        foregroundColor: AppColors.accent,
        title: Text(group.name),
        actions: [
          IconButton(
            onPressed: () => _rename(context),
            icon: const Icon(Icons.edit_rounded),
            tooltip: 'Zmień nazwę',
          ),
        ],
      ),
      bottomNavigationBar: const BottomMenu(),
      body: AnimatedBuilder(
        animation: PinLibrary.instance,
        builder: (context, _) => AnimatedBuilder(
          animation: ReviewGroupsLibrary.instance,
          builder: (context, _) {
            final groupsLibrary = ReviewGroupsLibrary.instance;            final current = groupsLibrary.items.firstWhere(
              (item) => item.id == group.id,
              orElse: () => group,
            );
            final pins = PinLibrary.instance.items;
            final inGroup = current.pinnedIds
                .map((id) => pins.where((pin) => pin.id == id).toList())
                .expand((items) => items)
                .toList();
            final available = pins
                .where((pin) => !current.pinnedIds.contains(pin.id))
                .toList();

            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  'Lekcje w grupie (${inGroup.length})',
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                if (inGroup.isEmpty)
                  const Text(
                    'Grupa jest pusta. Dodaj przypięte lekcje poniżej '
                    'albo przeciągnij kartę na kafelek grupy.',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                for (final pin in inGroup)
                  Card(
                    color: Colors.white.withValues(alpha: 0.9),
                    child: ListTile(
                      title: Text(pinFrontTitle(pin.title)),
                      subtitle: Text(pinJapaneseBack(pin)),
                      trailing: IconButton(
                        onPressed: () => groupsLibrary.removePinned(pin.id),
                        icon: const Icon(Icons.remove_circle_outline_rounded),
                        color: AppColors.accent,
                        tooltip: 'Usuń z grupy',
                      ),
                      onTap: () {
                        final screen = lessonScreenForId(pin.id);
                        if (screen == null) return;
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => screen),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 18),
                const Text(
                  'Dodaj przypiętą lekcję',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                if (available.isEmpty)
                  const Text(
                    'Wszystkie przypięte lekcje są już w tej grupie.',
                    style: TextStyle(color: AppColors.text, fontSize: 13),
                  ),
                for (final pin in available)
                  Card(
                    color: Colors.white.withValues(alpha: 0.9),
                    child: ListTile(
                      leading: const Icon(
                        Icons.add_circle_outline_rounded,
                        color: _jpColor,
                      ),
                      title: Text(pinFrontTitle(pin.title)),
                      subtitle: Text(pinJapaneseBack(pin)),
                      onTap: () =>
                          groupsLibrary.movePinned(current.id, pin.id),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _rename(BuildContext context) async {
    final controller = TextEditingController(text: group.name);
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Zmień nazwę grupy'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Nazwa grupy',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Anuluj'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(controller.text),
            child: const Text('Zapisz'),
          ),
        ],
      ),
    );
    if (name != null && name.trim().isNotEmpty) {
      ReviewGroupsLibrary.instance.rename(group.id, name);
    }
  }
}
