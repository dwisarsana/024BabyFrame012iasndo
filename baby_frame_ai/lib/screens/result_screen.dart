import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/shared_preferences_service.dart';
import '../models/baby_frame_project_model.dart';

class ResultScreen extends StatefulWidget {
  final String frameStyle;
  final String theme;

  const ResultScreen({
    super.key,
    required this.frameStyle,
    required this.theme,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _saved = false;

  Future<void> _saveFrame() async {
    final prefs = Provider.of<SharedPreferencesService>(context, listen: false);

    final project = BabyFrameProject(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      frameStyle: widget.frameStyle,
      theme: widget.theme,
      decorations: ['Hearts', 'Stars'], // mock
      sticker: 'Teddy Bear', // mock
      effect: 'Sparkle Effect', // mock
      decorationDensity: 0.8,
      colorSoftness: 0.9,
      sparkleIntensity: 0.7,
      previewImagePath: 'mock_generated_image_path',
      creationDate: DateTime.now(),
      cuteScore: 9.9,
      colorHarmony: 9.5,
      decorationBalance: 9.8,
      frameElegance: 9.6,
    );

    await prefs.saveProject(project);

    setState(() {
      _saved = true;
    });

    if (mounted) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text('Saved Successfully'),
          content: const Text('Your baby frame has been saved.'),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF7F9FF),
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Memory Created'),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 320,
                  height: 420,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDFBFF),
                    borderRadius: BorderRadius.circular(34),
                    border: Border.all(color: const Color(0xFFF6C9D7), width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFDCCCF4).withOpacity(0.5),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(CupertinoIcons.star_fill, color: Color(0xFFF6C9D7), size: 50),
                        const SizedBox(height: 20),
                        const Text(
                          'Beautiful Baby Memory',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4E4E52),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text('Style: ${widget.frameStyle}', style: const TextStyle(color: Color(0xFF4E4E52))),
                        Text('Theme: ${widget.theme}', style: const TextStyle(color: Color(0xFF4E4E52))),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDFBFF),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFB9D9F5).withOpacity(0.2),
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildMetricRow('Cute Score', 9.9),
                      const SizedBox(height: 10),
                      _buildMetricRow('Frame Harmony', 9.5),
                      const SizedBox(height: 10),
                      _buildMetricRow('Theme Balance', 9.8),
                      const SizedBox(height: 10),
                      _buildMetricRow('Decoration Level', 9.6),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton.filled(
                    onPressed: _saved ? null : _saveFrame,
                    child: Text(_saved ? 'Saved' : 'Save Frame'),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: const Color(0xFFB9D9F5),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('Back to Home', style: TextStyle(color: Color(0xFF4E4E52))),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetricRow(String title, double score) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Color(0xFF4E4E52), fontWeight: FontWeight.w500)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFCBEAD7),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
            '$score',
            style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4E4E52)),
          ),
        ),
      ],
    );
  }
}
