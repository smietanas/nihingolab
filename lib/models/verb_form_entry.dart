enum VerbGroup {
  ichidan,
  godan;

  String get label => switch (this) {
    ichidan => 'いちだん',
    godan => 'ごだん',
  };

  static VerbGroup? fromText(String value) {
    final text = value.trim().toLowerCase();
    if (text.contains('いちだん') || text.contains('ichidan') || text == '1') {
      return VerbGroup.ichidan;
    }
    if (text.contains('ごだん') || text.contains('godan') || text == '5') {
      return VerbGroup.godan;
    }
    return null;
  }
}

typedef VerbFormInput = ({
  VerbGroup? group,
  String polish,
  String plain,
  String masu,
  String te,
  String nai,
  String mashita,
  String masen,
  String masendeshita,
  String tai,
});

enum VerbForm {
  masu,
  te,
  nai,
  mashita,
  masen,
  masendeshita,
  tai;

  String get label => switch (this) {
    masu => '～ます',
    te => '～て',
    nai => '～ない',
    mashita => '～ました',
    masen => '～ません',
    masendeshita => '～ませんでした',
    tai => '～たい',
  };
}

class VerbFormEntry {
  const VerbFormEntry({
    required this.id,
    required this.polish,
    required this.plain,
    this.group,
    this.masu = '',
    this.te = '',
    this.nai = '',
    this.mashita = '',
    this.masen = '',
    this.masendeshita = '',
    this.tai = '',
  });

  final String id;
  final String polish;
  final String plain;
  final VerbGroup? group;
  final String masu;
  final String te;
  final String nai;
  final String mashita;
  final String masen;
  final String masendeshita;
  final String tai;

  String valueFor(VerbForm form) => switch (form) {
    VerbForm.masu => masu,
    VerbForm.te => te,
    VerbForm.nai => nai,
    VerbForm.mashita => mashita,
    VerbForm.masen => masen,
    VerbForm.masendeshita => masendeshita,
    VerbForm.tai => tai,
  };

  bool hasForm(VerbForm form) => valueFor(form).trim().isNotEmpty;

  List<VerbForm> get availableForms =>
      VerbForm.values.where(hasForm).toList();

  Map<String, dynamic> toJson() => {
    'id': id,
    'polish': polish,
    'plain': plain,
    'group': group?.name,
    'masu': masu,
    'te': te,
    'nai': nai,
    'mashita': mashita,
    'masen': masen,
    'masendeshita': masendeshita,
    'tai': tai,
  };

  factory VerbFormEntry.fromJson(Map<String, dynamic> json) {
    final rawGroup = json['group'] as String?;
    return VerbFormEntry(
      id: json['id'] as String,
      polish: json['polish'] as String,
      plain: json['plain'] as String,
      group: rawGroup == null ? null : VerbGroup.values.where((value) => value.name == rawGroup).firstOrNull,
      masu: json['masu'] as String? ?? '',
      te: json['te'] as String? ?? '',
      nai: json['nai'] as String? ?? '',
      mashita: json['mashita'] as String? ?? '',
      masen: json['masen'] as String? ?? '',
      masendeshita: json['masendeshita'] as String? ?? '',
      tai: json['tai'] as String? ?? '',
    );
  }
}
