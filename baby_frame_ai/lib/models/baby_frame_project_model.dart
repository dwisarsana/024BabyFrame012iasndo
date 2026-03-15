import 'dart:convert';

class BabyFrameProject {
  final String id;
  final String frameStyle;
  final String theme;
  final List<String> decorations;
  final String sticker;
  final String effect;
  final double decorationDensity;
  final double colorSoftness;
  final double sparkleIntensity;
  final String previewImagePath;
  final DateTime creationDate;
  final double cuteScore;
  final double colorHarmony;
  final double decorationBalance;
  final double frameElegance;

  BabyFrameProject({
    required this.id,
    required this.frameStyle,
    required this.theme,
    required this.decorations,
    required this.sticker,
    required this.effect,
    required this.decorationDensity,
    required this.colorSoftness,
    required this.sparkleIntensity,
    required this.previewImagePath,
    required this.creationDate,
    required this.cuteScore,
    required this.colorHarmony,
    required this.decorationBalance,
    required this.frameElegance,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'frameStyle': frameStyle,
      'theme': theme,
      'decorations': decorations,
      'sticker': sticker,
      'effect': effect,
      'decorationDensity': decorationDensity,
      'colorSoftness': colorSoftness,
      'sparkleIntensity': sparkleIntensity,
      'previewImagePath': previewImagePath,
      'creationDate': creationDate.toIso8601String(),
      'cuteScore': cuteScore,
      'colorHarmony': colorHarmony,
      'decorationBalance': decorationBalance,
      'frameElegance': frameElegance,
    };
  }

  factory BabyFrameProject.fromMap(Map<String, dynamic> map) {
    return BabyFrameProject(
      id: map['id'] ?? '',
      frameStyle: map['frameStyle'] ?? '',
      theme: map['theme'] ?? '',
      decorations: List<String>.from(map['decorations'] ?? []),
      sticker: map['sticker'] ?? '',
      effect: map['effect'] ?? '',
      decorationDensity: map['decorationDensity']?.toDouble() ?? 0.0,
      colorSoftness: map['colorSoftness']?.toDouble() ?? 0.0,
      sparkleIntensity: map['sparkleIntensity']?.toDouble() ?? 0.0,
      previewImagePath: map['previewImagePath'] ?? '',
      creationDate: DateTime.parse(map['creationDate']),
      cuteScore: map['cuteScore']?.toDouble() ?? 0.0,
      colorHarmony: map['colorHarmony']?.toDouble() ?? 0.0,
      decorationBalance: map['decorationBalance']?.toDouble() ?? 0.0,
      frameElegance: map['frameElegance']?.toDouble() ?? 0.0,
    );
  }

  String toJson() => json.encode(toMap());

  factory BabyFrameProject.fromJson(String source) => BabyFrameProject.fromMap(json.decode(source));
}
