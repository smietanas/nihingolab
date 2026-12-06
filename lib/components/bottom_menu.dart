import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

import '../components/app_guide.dart';
import '../screens/admin/admin_screen.dart';
import '../screens/common/info_screen.dart';

class BottomMenu extends StatefulWidget {
  const BottomMenu({super.key, this.initialIndex = -1});

  final int initialIndex;

  @override
  State<BottomMenu> createState() => _BottomMenuState();
}

class _BottomMenuState extends State<BottomMenu> {
  static const Color _accent = AppColors.accent;
  static const Color _inactive = AppColors.inactive;

  String? _selectedLabel;

  void _goHome() {
    final navigator = Navigator.of(context);
    if (!navigator.canPop()) {
      return;
    }
    navigator.pushNamedAndRemoveUntil('/main', (route) => false);
  }

  void _openAdmin() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AdminScreen()),
    );
  }

  void _openInfo() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const InfoScreen(
          title: 'O aplikacji',
          body: appInfoText,
          menuIndex: 2,
        ),
      ),
    );
  }

  void _openAuthor() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const InfoScreen(
          title: 'O autorze',
          body: authorInfoText,
          menuIndex: 3,
        ),
      ),
    );
  }

  List<({IconData icon, String tooltip, VoidCallback onTap})> _items() {
    final items = <({IconData icon, String tooltip, VoidCallback onTap})>[
      (
        icon: Icons.home_rounded,
        tooltip: 'Ekran główny',
        onTap: _goHome,
      ),
    ];

    items.add((
      icon: Icons.quiz_rounded,
      tooltip: 'O aplikacji',
      onTap: _openInfo,
    ));
    items.add((
      icon: Icons.person_rounded,
      tooltip: 'O autorze',
      onTap: _openAuthor,
    ));

    items.add((
      icon: Icons.admin_panel_settings_rounded,
      tooltip: 'Panel administratora',
      onTap: _openAdmin,
    ));

    items.add((
      icon: Icons.help_outline_rounded,
      tooltip: 'Przewodnik',
      onTap: () => AppGuide.show(context),
    ));

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final items = _items();

    return Container(
          padding: const EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(16),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.brown.withValues(alpha: 0.12),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (final item in items)
                  _BottomMenuItem(
                    icon: item.icon,
                    tooltip: item.tooltip,
                    selected: _selectedLabel == item.tooltip,
                    onTap: () {
                      setState(() => _selectedLabel = item.tooltip);
                      item.onTap();
                    },
                  ),
              ],
            ),
          ),
        );
  }
}

class _BottomMenuItem extends StatelessWidget {
  const _BottomMenuItem({
    required this.icon,
    required this.tooltip,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Tooltip(
        message: tooltip,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFF3E2C6) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: 23,
            color: selected
                ? _BottomMenuState._accent
                : _BottomMenuState._inactive,
          ),
        ),
      ),
    );
  }
}
