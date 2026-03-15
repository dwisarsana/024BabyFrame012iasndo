import '../models/baby_frame_project_model.dart';

class MockData {
  static final List<String> frameStyles = [
    'Cute Rounded Frame',
    'Floral Frame',
    'Cloud Frame',
    'Cartoon Frame',
    'Minimal Pastel Frame',
  ];

  static final List<String> themes = [
    'Soft Pastel Background',
    'Dreamy Clouds',
    'Floral Garden',
    'Rainbow Theme',
    'Starry Dream Theme',
  ];

  static final List<String> decorationOptions = [
    'Hearts',
    'Stars',
    'Butterflies',
    'Ribbons',
    'Balloons',
  ];

  static final List<String> stickerOptions = [
    'Teddy Bear',
    'Baby Bottle',
    'Pacifier',
    'Baby Crown',
    'Cute Animals',
  ];

  static final List<String> effects = [
    'Sparkle Effect',
    'Glow Effect',
    'Pastel Gradient Overlay',
  ];

  static final BabyFrameProject lastProject = BabyFrameProject(
    id: 'mock_1',
    frameStyle: 'Cute Rounded Frame',
    theme: 'Dreamy Clouds',
    decorations: ['Hearts', 'Stars'],
    sticker: 'Teddy Bear',
    effect: 'Sparkle Effect',
    decorationDensity: 0.5,
    colorSoftness: 0.8,
    sparkleIntensity: 0.6,
    previewImagePath: 'mock_image_path',
    creationDate: DateTime.now().subtract(const Duration(days: 1)),
    cuteScore: 9.5,
    colorHarmony: 8.8,
    decorationBalance: 9.0,
    frameElegance: 8.5,
  );

  static final List<BabyFrameProject> historyProjects = [
    lastProject,
    BabyFrameProject(
      id: 'mock_2',
      frameStyle: 'Floral Frame',
      theme: 'Floral Garden',
      decorations: ['Butterflies', 'Ribbons'],
      sticker: 'Baby Crown',
      effect: 'Pastel Gradient Overlay',
      decorationDensity: 0.7,
      colorSoftness: 0.9,
      sparkleIntensity: 0.3,
      previewImagePath: 'mock_image_path_2',
      creationDate: DateTime.now().subtract(const Duration(days: 3)),
      cuteScore: 8.9,
      colorHarmony: 9.2,
      decorationBalance: 8.5,
      frameElegance: 9.0,
    ),
  ];
}
