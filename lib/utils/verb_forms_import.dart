import '../models/verb_form_entry.dart';

List<VerbFormInput> parseVerbFormsFile(String source) {
  final text = source
      .replaceAll('\ufeff', '')
      .replaceAll('\r\n', '\n')
      .replaceAll('\r', '\n')
      .trim();
  if (text.isEmpty) {
    throw const FormatException('Plik lub wklejony tekst jest pusty.');
  }

  final items = <VerbFormInput>[];
  for (final line in text.split('\n')) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || _isHeader(trimmed)) {
      continue;
    }

    final fields = _split(trimmed);
    if (fields.length < 3) {
      continue;
    }

    final polish = _clean(fields[1]);
    final plain = _clean(fields[2]);
    if (polish.isEmpty || plain.isEmpty) {
      continue;
    }

    items.add(
      (
        group: VerbGroup.fromText(fields[0]),
        polish: polish,
        plain: plain,
        masu: fields.length > 3 ? _clean(fields[3]) : '',
        te: fields.length > 4 ? _clean(fields[4]) : '',
        nai: fields.length > 5 ? _clean(fields[5]) : '',
        mashita: fields.length > 6 ? _clean(fields[6]) : '',
        masen: fields.length > 7 ? _clean(fields[7]) : '',
        masendeshita: fields.length > 8 ? _clean(fields[8]) : '',
        tai: fields.length > 9 ? _clean(fields[9]) : '',
      ),
    );
  }

  if (items.isEmpty) {
    throw const FormatException(
      'Nie znaleziono czasowników. Oczekiwany format: '
      'いちだん・ごだん、znaczenie po polsku, forma prosta, ～ます, ～て, ～ない, '
      '～ました, ～ません, ～ませんでした, ～たい.',
    );
  }
  return items;
}

List<String> _split(String line) {
  final separator = line.contains('、')
      ? '、'
      : line.contains('\t')
      ? '\t'
      : line.contains(';')
      ? ';'
      : ',';
  return line.split(separator).map(_clean).toList();
}

String _clean(String value) {
  var text = value.trim();
  if (text.length >= 2 &&
      text.startsWith('"') &&
      text.endsWith('"')) {
    text = text.substring(1, text.length - 1);
  }
  return text
      .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

bool _isHeader(String line) {
  final lower = line.toLowerCase();
  return lower.contains('forma prosta') ||
      lower.contains('polish') ||
      (lower.contains('czasownik') && lower.contains('pol'));
}
