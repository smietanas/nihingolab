import 'package:flutter/material.dart';

enum _QuickForm { te, ta }

class QuickFormsDrawer extends StatefulWidget {
  const QuickFormsDrawer({super.key, required this.child});

  final Widget child;

  @override
  State<QuickFormsDrawer> createState() => _QuickFormsDrawerState();
}

class _QuickFormsDrawerState extends State<QuickFormsDrawer> {
  _QuickForm? _open;

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _purple = Color(0xFF7B1FA2);
  static const Color _green = Color(0xFF2E7D32);
  static const Color _orange = Color(0xFFEF6C00);
  static const Color _blue = Color(0xFF1E88E5);
  static const Color _red = Color(0xFFC62828);
  static const double _handleWidth = 34;

  void _toggle(_QuickForm form) {
    setState(() => _open = _open == form ? null : form);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final panelWidth = constraints.maxWidth < 560
            ? (constraints.maxWidth - 44).clamp(260.0, 480.0).toDouble()
            : 420.0;

        return Stack(
          children: [
            Positioned.fill(child: widget.child),
            if (_open != null)
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => setState(() => _open = null),
                  child: const ColoredBox(color: Color(0x33000000)),
                ),
              ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              right: _open == null ? -panelWidth : 0,
              top: 0,
              bottom: 0,
              width: panelWidth,
              child: _open == null ? const SizedBox.shrink() : _panel(_open!),
            ),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: _handleWidth,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _handle(_QuickForm.te),
                  const SizedBox(height: 8),
                  _handle(_QuickForm.ta),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _handle(_QuickForm form) {
    final active = _open == form;
    final label = form == _QuickForm.te ? 'て' : 'た';
    final color = active ? Colors.white : _accent;

    return Material(
      color: active ? _accent : Colors.white.withValues(alpha: 0.96),
      borderRadius: const BorderRadius.horizontal(left: Radius.circular(14)),
      elevation: 4,
      shadowColor: Colors.brown.withValues(alpha: 0.3),
      child: InkWell(
        borderRadius: const BorderRadius.horizontal(
          left: Radius.circular(14),
        ),
        onTap: () => _toggle(form),
        child: Container(
          width: _handleWidth,
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Icon(
                active
                    ? Icons.chevron_right_rounded
                    : Icons.chevron_left_rounded,
                size: 11,
                color: color,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _panel(_QuickForm form) {
    final isTe = form == _QuickForm.te;

    return Material(
      color: const Color(0xFFFFFBF4),
      elevation: 14,
      shadowColor: Colors.brown.withValues(alpha: 0.35),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBF4), Color(0xFFF3E2C6)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 44, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        isTe ? 'Forma て – ściąga' : 'Forma た – ściąga',
                        style: const TextStyle(
                          color: _accent,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _open = null),
                      icon: const Icon(Icons.close_rounded),
                      color: _accent,
                    ),
                  ],
                ),
              ),
              Container(height: 1, color: _border),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 14, 44, 24),
                  child: isTe ? _teContent() : _taContent(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _teContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('FORMA PROSTA – czasowniki zakończone na:', _purple),
        _rule(
          '– TSU / – RU / – U',
          'TTE (って)',
          'つくる → つくって, まつ → まって, つかう → つかって',
          _purple,
        ),
        _rule(
          '– KU',
          'ITE (いて)',
          'かく → かいて, さく → さいて',
          _green,
        ),
        _rule(
          '– BU / – MU / – NU',
          'NDE (んで)',
          'よぶ → よんで, よむ → よんで, しぬ → しんで',
          _orange,
        ),
        _rule(
          '– GU',
          'IDE (いで)',
          'およぐ → およいで, いそぐ → いそいで',
          _blue,
        ),
        _rule(
          '– SU',
          'SHITE (して)',
          'はなす → はなして, さす → さして',
          _red,
        ),
        const SizedBox(height: 8),
        _sectionTitle('Nieregularne', _red),
        _example('する → して', 'Robić', _red),
        _example('くる → きて', 'Przyjść, przybyć', _red),
        _example('いく → いって', 'Iść, jechać', _red),
      ],
    );
  }

  Widget _taContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('FORMA PROSTA – czasowniki zakończone na:', _purple),
        _rule(
          '– TSU / – RU / – U',
          'TTA (った)',
          'つくる → つくった, かえる → かえった, まつ → まった',
          _purple,
        ),
        _rule(
          '– KU',
          'ITA (いた)',
          'かく → かいた, さく → さいた',
          _green,
        ),
        _rule(
          '– BU / – MU / – NU',
          'NDA (んだ)',
          'まなぶ → まなんだ, よむ → よんだ, しぬ → しんだ',
          _orange,
        ),
        _rule(
          '– GU',
          'IDA (いだ)',
          'かせぐ → かせいだ, さわぐ → さわいだ, いそぐ → いそいだ',
          _blue,
        ),
        _rule(
          '– SU',
          'SHITA (した)',
          'はなす → はなした, さす → さした',
          _red,
        ),
        const SizedBox(height: 8),
        _sectionTitle('Nieregularne', _red),
        _example('する → した', 'Robić', _red),
        _example('くる → きた', 'Przyjść, przybyć', _red),
        _example('いく → いった', 'Iść, jechać', _red),
      ],
    );
  }

  Widget _sectionTitle(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: color,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _rule(String condition, String result, String examples, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              style: const TextStyle(fontSize: 13.5, height: 1.35),
              children: [
                TextSpan(
                  text: condition,
                  style: TextStyle(color: color, fontWeight: FontWeight.w700),
                ),
                const TextSpan(
                  text: '  →  ',
                  style: TextStyle(color: Color(0xFF9E8B72)),
                ),
                TextSpan(
                  text: result,
                  style: TextStyle(
                    color: color,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          if (examples.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(
              examples,
              style: TextStyle(
                color: _text.withValues(alpha: 0.8),
                fontSize: 12.5,
                height: 1.35,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _example(String japanese, String note, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            japanese,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            note,
            style: TextStyle(
              color: _text.withValues(alpha: 0.75),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
