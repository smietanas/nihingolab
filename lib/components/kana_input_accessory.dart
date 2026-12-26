import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/kana.dart';
import '../navigation.dart';

class KanaInputAccessory extends StatefulWidget {
  const KanaInputAccessory({super.key, required this.child});

  final Widget child;

  @override
  State<KanaInputAccessory> createState() => _KanaInputAccessoryState();
}

class _KanaInputAccessoryState extends State<KanaInputAccessory> {
  bool _visible = false;
  bool _katakana = false;
  BuildContext? _fieldContext;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_onFocusChanged);
    super.dispose();
  }

  void _onFocusChanged() {
    final focus = FocusManager.instance.primaryFocus;
    final context = focus?.context;
    final editable =
        context != null &&
        context.findAncestorWidgetOfExactType<EditableText>() != null;
    if (editable != _visible || (editable && _fieldContext != context)) {
      setState(() {
        _visible = editable;
        _fieldContext = context;
      });
    }
  }

  Future<void> _insert(String character, BuildContext? fieldContext) async {
    if (fieldContext == null || !fieldContext.mounted) return;
    await Clipboard.setData(ClipboardData(text: character));
    if (!fieldContext.mounted) return;
    Actions.invoke(
      fieldContext,
      const PasteTextIntent(SelectionChangedCause.keyboard),
    );
  }

  void _openPicker() {
    final navigatorContext = appNavigatorKey.currentContext;
    if (navigatorContext == null) return;
    final fieldContext = _fieldContext;

    showModalBottomSheet<void>(
      context: navigatorContext,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Container(
          height: 420,
          decoration: const BoxDecoration(
            color: Color(0xFFFFFBF4),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Wybierz znak',
                        style: TextStyle(
                          color: Color(0xFF8C5A2B),
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _katakana = !_katakana),
                      child: Text(_katakana ? 'Hiragana' : 'Katakana'),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(sheetContext).pop(),
                      icon: const Icon(Icons.close_rounded),
                      color: const Color(0xFF8C5A2B),
                      tooltip: 'Zamknij',
                    ),
                  ],
                ),
              ),
              const Divider(color: Color(0xFFE6CFA8)),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 8,
                  padding: const EdgeInsets.all(16),
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  children: [
                    for (final group in hiraganaGroups)
                      for (final entry in group.entries)
                        _KanaKey(
                          label: _katakana
                              ? _toKatakana(entry.character)
                              : entry.character,
                          onTap: () => _insert(
                            _katakana
                                ? _toKatakana(entry.character)
                                : entry.character,
                            fieldContext,
                          ),
                        ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _toKatakana(String value) {
    final buffer = StringBuffer();
    for (final character in value.split('')) {
      final code = character.codeUnitAt(0);
      if (code >= 0x3041 && code <= 0x3096) {
        buffer.write(String.fromCharCode(code + 0x60));
      } else {
        buffer.write(character);
      }
    }
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (_visible)
          Positioned(
            right: 12,
            bottom: 92,
            child: Material(
              color: const Color(0xFF8C5A2B),
              borderRadius: BorderRadius.circular(16),
              elevation: 4,
              shadowColor: Colors.brown.withValues(alpha: 0.35),
              child: InkWell(
                onTap: _openPicker,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.keyboard_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      SizedBox(height: 2),
                      Text(
                        'かな',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _KanaKey extends StatelessWidget {
  const _KanaKey({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF3E2C6),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE6CFA8)),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF5C4632),
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
