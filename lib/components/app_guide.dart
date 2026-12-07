import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _guideKey = 'app_guide_v1';
const Color _accent = Color(0xFF8C5A2B);
const Color _text = Color(0xFF5C4632);

class _GuidePage {
  const _GuidePage({
    required this.icon,
    required this.title,
    required this.body,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color color;
}

const List<_GuidePage> _pages = [
  _GuidePage(
    icon: Icons.flip_rounded,
    title: 'Kafelki mają dwie strony',
    body: 'W Ogólnych, Liczbowych, Gramatykach i Szybkiej powtórce '
        'kliknij małą ikonę z znakiem ↻ przy kafelku, aby odwrócić kartę. '
        'Zobaczysz japońską stronę. Kliknięcie reszty kafelka otwiera lekcję.',
    color: Color(0xFF7B1FA2),
  ),
  _GuidePage(
    icon: Icons.admin_panel_settings_rounded,
    title: 'Dolne menu i panel admina',
    body: 'Na dole każdego ekranu masz skróty: dom, informacje, autor '
        'oraz panel administratora. Nie musisz wracać strzałkami, '
        'aby dodać przykłady, pytania czy listy z internetu.',
    color: Color(0xFF00897B),
  ),
  _GuidePage(
    icon: Icons.folder_rounded,
    title: 'Powtórki i grupy',
    body: 'Przypinaj lekcje pinezką w ich nagłówku. W Szybkiej powtórce '
        'przycisk „+” tworzy grupę. Przeciągnij kartę na kafelek grupy — '
        'karta znika z listy i jest dostępna po kliknięciu folderu.',
    color: Color(0xFFEF6C00),
  ),
  _GuidePage(
    icon: Icons.cloud_download_rounded,
    title: 'Listy z internetu',
    body: 'W panelu admina otwórz „Listy z internetu". Gotowe kafelki '
        'Pytania i Zdania pobierają listy JSON z JSONBin, pokazują podgląd '
        'i pozwalają wybrać, gdzie je zaimportować.',
    color: Color(0xFF5C6BC0),
  ),
  _GuidePage(
    icon: Icons.favorite_rounded,
    title: 'Baw się dobrze!',
    body: 'Baw się dobrze i ucz pilnie razem z naszą aplikacją. '
        'Jak masz jakieś pomysły, zgłoś je do nas za pomocą kafelka '
        'w panelu admina.',
    color: Color(0xFFC0392B),
  ),
];

class AppGuide {
  const AppGuide._();

  static Future<bool> shouldShow() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_guideKey) != true;
  }

  static Future<void> markShown() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_guideKey, true);
  }

  static Future<void> show(
    BuildContext context, {
    int initialPage = 0,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: '/guide'),
        builder: (_) => _GuideScreen(initialPage: initialPage),
      ),
    );
  }
}

class _GuideScreen extends StatefulWidget {
  const _GuideScreen({required this.initialPage});

  final int initialPage;

  @override
  State<_GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<_GuideScreen> {
  late final PageController _controller;
  late int _page;

  @override
  void initState() {
    super.initState();
    _page = widget.initialPage;
    _controller = PageController(initialPage: widget.initialPage);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish() {
    AppGuide.markShown();
    Navigator.of(context).maybePop();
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
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: _finish,
                  icon: const Icon(Icons.close_rounded),
                  color: _accent,
                  tooltip: 'Zamknij przewodnik',
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (page) => setState(() => _page = page),
                  itemCount: _pages.length,
                  itemBuilder: (context, index) => _pageCard(_pages[index]),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var index = 0; index < _pages.length; index++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: index == _page ? 18 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: index == _page
                            ? _accent
                            : _accent.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Row(
                  children: [
                    TextButton(
                      onPressed: _finish,
                      child: const Text('Pomiń'),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: () {
                        if (_page == _pages.length - 1) {
                          _finish();
                        } else {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 280),
                            curve: Curves.easeOut,
                          );
                        }
                      },
                      child: Text(
                        _page == _pages.length - 1 ? 'Gotowe' : 'Dalej',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pageCard(_GuidePage page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: page.color.withValues(alpha: 0.3)),
              boxShadow: [
                BoxShadow(
                  color: page.color.withValues(alpha: 0.14),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 78,
                  height: 78,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: page.color.withValues(alpha: 0.13),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(page.icon, color: page.color, size: 38),
                ),
                const SizedBox(height: 20),
                Text(
                  page.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: _accent,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  page.body,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: _text,
                    fontSize: 14.5,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
