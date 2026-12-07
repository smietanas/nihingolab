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

  double? _dragStartX;
  double? _dragEndX;

  String? get _currentRoute => ModalRoute.of(context)?.settings.name;

  String get _highlightedRoute {
    final route = _currentRoute;
    if (route != null &&
        (route == '/admin' ||
            route == '/info/app' ||
            route == '/info/author' ||
            route == '/guide')) {
      return route;
    }
    return '/main';
  }

  void _goHome() {
    final navigator = Navigator.of(context);
    if (!navigator.canPop()) {
      return;
    }
    navigator.pushNamedAndRemoveUntil('/main', (route) => false);
  }

  void _openAdmin() {
    Navigator.of(context).push(
      MaterialPageRoute(
        settings: const RouteSettings(name: '/admin'),
        builder: (_) => const AdminScreen(),
      ),
    );
  }

  void _openInfo() {
    Navigator.of(context).push(
      MaterialPageRoute(
        settings: const RouteSettings(name: '/info/app'),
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
        settings: const RouteSettings(name: '/info/author'),
        builder: (_) => const InfoScreen(
          title: 'O autorze',
          body: authorInfoText,
          menuIndex: 3,
        ),
      ),
    );
  }

  List<({
    IconData icon,
    String tooltip,
    String routeName,
    VoidCallback onTap,
  })> _items() {
    final items = <({
      IconData icon,
      String tooltip,
      String routeName,
      VoidCallback onTap,
    })>[
      (
        icon: Icons.home_rounded,
        tooltip: 'Ekran główny',
        routeName: '/main',
        onTap: _goHome,
      ),
    ];

    items.add((
      icon: Icons.quiz_rounded,
      tooltip: 'O aplikacji',
      routeName: '/info/app',
      onTap: _openInfo,
    ));
    items.add((
      icon: Icons.person_rounded,
      tooltip: 'O autorze',
      routeName: '/info/author',
      onTap: _openAuthor,
    ));

    items.add((
      icon: Icons.admin_panel_settings_rounded,
      tooltip: 'Panel administratora',
      routeName: '/admin',
      onTap: _openAdmin,
    ));

    items.add((
      icon: Icons.help_outline_rounded,
      tooltip: 'Przewodnik',
      routeName: '/guide',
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
          child: GestureDetector(
            onHorizontalDragStart: (details) {
              _dragStartX = details.globalPosition.dx;
              _dragEndX = _dragStartX;
            },
            onHorizontalDragUpdate: (details) {
              _dragEndX = details.globalPosition.dx;
            },
            onHorizontalDragEnd: (details) {
              final start = _dragStartX;
              final end = _dragEndX;
              _dragStartX = null;
              _dragEndX = null;
              if (start == null || end == null) return;

              final delta = end - start;
              final velocity = details.primaryVelocity ?? 0;
              if (delta.abs() < 24 && velocity.abs() < 200) return;

              final index = items.indexWhere(
                (item) => item.routeName == _highlightedRoute,
              );
              if (index < 0) return;

              final movement = velocity.abs() >= 200 ? velocity : delta;
              final direction = movement < 0 ? 1 : -1;
              final next = (index + direction + items.length) % items.length;
              if (items[next].routeName == _currentRoute) return;
              items[next].onTap();
            },
            child: SafeArea(
              top: false,
              child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (final item in items)
                  _BottomMenuItem(
                    icon: item.icon,
                    tooltip: item.tooltip,
                    selected: _highlightedRoute == item.routeName,
                    onTap: () {
                      if (_currentRoute == item.routeName) return;
                      item.onTap();
                    },
                  ),
              ],
            ),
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
