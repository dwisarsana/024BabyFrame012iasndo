import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';
import 'result_screen.dart';

class ProductionScreen extends StatefulWidget {
  const ProductionScreen({super.key});

  @override
  State<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends State<ProductionScreen> {
  int _currentStep = 1;
  bool _isGenerating = false;

  // Selections
  String _selectedFrameStyle = MockData.frameStyles[0];
  String _selectedTheme = MockData.themes[0];
  String _selectedSticker = MockData.stickerOptions[0];
  String _selectedEffect = MockData.effects[0];
  double _decorationDensity = 0.5;
  double _colorSoftness = 0.5;

  void _nextStep() {
    if (_currentStep < 3) {
      setState(() {
        _currentStep++;
      });
    } else {
      _startGeneration();
    }
  }

  void _prevStep() {
    if (_currentStep > 1) {
      setState(() {
        _currentStep--;
      });
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _startGeneration() async {
    setState(() {
      _isGenerating = true;
    });

    // Simulate cinematic generation delay
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      CupertinoPageRoute(
        builder: (_) => ResultScreen(
          frameStyle: _selectedFrameStyle,
          theme: _selectedTheme,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isGenerating) {
      return _buildGenerationScreen();
    }

    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF7F9FF),
      navigationBar: CupertinoNavigationBar(
        middle: Text('Step $_currentStep of 3'),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.back),
          onPressed: _prevStep,
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _nextStep,
          child: Text(_currentStep == 3 ? 'Generate' : 'Next'),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                _currentStep == 1
                    ? 'Upload Baby Photo'
                    : _currentStep == 2
                        ? 'Styling'
                        : 'Preview',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4E4E52),
                ),
              ),
            ),
            Expanded(
              child: _buildCurrentStep(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 1:
        return _buildStep1Upload();
      case 2:
        return _buildStep2Styling();
      case 3:
        return _buildStep3Preview();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStep1Upload() {
    return Center(
      child: Container(
        width: 300,
        height: 400,
        decoration: BoxDecoration(
          color: const Color(0xFFFDFBFF),
          borderRadius: BorderRadius.circular(34),
          border: Border.all(color: const Color(0xFFB9D9F5), width: 2),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(CupertinoIcons.cloud_upload, size: 60, color: Color(0xFFF6C9D7)),
            SizedBox(height: 20),
            Text(
              'Upload your baby photo.',
              style: TextStyle(
                color: Color(0xFF4E4E52),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Tap or drag here',
              style: TextStyle(color: CupertinoColors.systemGrey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep2Styling() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        _buildSectionTitle('Frame Style'),
        _buildOptionsRow(MockData.frameStyles, _selectedFrameStyle, (val) => setState(() => _selectedFrameStyle = val)),
        _buildSectionTitle('Theme Background'),
        _buildOptionsRow(MockData.themes, _selectedTheme, (val) => setState(() => _selectedTheme = val)),
        _buildSectionTitle('Baby Sticker'),
        _buildOptionsRow(MockData.stickerOptions, _selectedSticker, (val) => setState(() => _selectedSticker = val)),
        _buildSectionTitle('Effect'),
        _buildOptionsRow(MockData.effects, _selectedEffect, (val) => setState(() => _selectedEffect = val)),
        _buildSectionTitle('Cute Mood Controls'),
        Row(
          children: [
            const Text('Density'),
            Expanded(
              child: CupertinoSlider(
                value: _decorationDensity,
                onChanged: (val) => setState(() => _decorationDensity = val),
              ),
            ),
          ],
        ),
        Row(
          children: [
            const Text('Softness'),
            Expanded(
              child: CupertinoSlider(
                value: _colorSoftness,
                onChanged: (val) => setState(() => _colorSoftness = val),
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildOptionsRow(List<String> options, String selected, Function(String) onSelect) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: options.length,
        itemBuilder: (context, index) {
          final isSelected = options[index] == selected;
          return GestureDetector(
            onTap: () => onSelect(options[index]),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFF6C9D7) : const Color(0xFFFDFBFF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? const Color(0xFFF6C9D7) : const Color(0xFFB9D9F5),
                ),
              ),
              child: Center(
                child: Text(
                  options[index],
                  style: TextStyle(
                    color: isSelected ? const Color(0xFF4E4E52) : const Color(0xFF4E4E52).withOpacity(0.7),
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF4E4E52),
        ),
      ),
    );
  }

  Widget _buildStep3Preview() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: 300,
            height: 400,
            decoration: BoxDecoration(
              color: const Color(0xFFFDFBFF),
              borderRadius: BorderRadius.circular(34),
              border: Border.all(color: const Color(0xFFDCCCF4), width: 3),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFF6C9D7).withOpacity(0.5),
                  blurRadius: 20,
                  spreadRadius: 5,
                )
              ],
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Before / After Comparison'),
                  const SizedBox(height: 20),
                  Text('Style: $_selectedFrameStyle'),
                  Text('Theme: $_selectedTheme'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          _buildMetric('Cute Score', 9.8),
          _buildMetric('Color Harmony', 9.2),
          _buildMetric('Decoration Balance', 8.9),
          const SizedBox(height: 20),
          CupertinoButton.filled(
            onPressed: _startGeneration,
            child: const Text('Generate Baby Frame'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildMetric(String label, double score) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF4E4E52))),
          Text('$score', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFF6C9D7))),
        ],
      ),
    );
  }

  Widget _buildGenerationScreen() {
    return const CupertinoPageScaffold(
      backgroundColor: Color(0xFFF7F9FF),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CupertinoActivityIndicator(radius: 20),
            SizedBox(height: 30),
            Text(
              'Creating your baby memory...',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4E4E52),
              ),
            ),
            SizedBox(height: 10),
            Text(
              '✨ Adding sparkles... ✨',
              style: TextStyle(color: Color(0xFFB9D9F5)),
            )
          ],
        ),
      ),
    );
  }
}
