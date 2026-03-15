import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/shared_preferences_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _appearanceMode = 'Baby Dream';
  String _animationLevel = 'Balanced';
  bool _hapticFeedback = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = Provider.of<SharedPreferencesService>(context, listen: false);
    final settings = await prefs.getSettings();
    setState(() {
      _appearanceMode = settings['appearance_mode'] ?? 'Baby Dream';
      _animationLevel = settings['animation_mode'] ?? 'Balanced';
      _hapticFeedback = settings['haptic_feedback'] ?? true;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = Provider.of<SharedPreferencesService>(context, listen: false);
    await prefs.saveSettings({
      'appearance_mode': _appearanceMode,
      'animation_mode': _animationLevel,
      'haptic_feedback': _hapticFeedback,
    });
  }

  void _showAppearancePicker() {
    final modes = ['Baby Dream', 'Soft Pastel', 'Light Minimal'];
    showCupertinoModalPopup(
      context: context,
      builder: (_) => Container(
        height: 250,
        color: const Color(0xFFFDFBFF),
        child: Column(
          children: [
            SizedBox(
              height: 190,
              child: CupertinoPicker(
                itemExtent: 32,
                scrollController: FixedExtentScrollController(
                  initialItem: modes.indexOf(_appearanceMode),
                ),
                onSelectedItemChanged: (index) {
                  setState(() {
                    _appearanceMode = modes[index];
                  });
                  _saveSettings();
                },
                children: modes.map((m) => Text(m, style: const TextStyle(color: Color(0xFF4E4E52)))).toList(),
              ),
            ),
            CupertinoButton(
              child: const Text('Done'),
              onPressed: () => Navigator.of(context).pop(),
            )
          ],
        ),
      ),
    );
  }

  void _showAnimationPicker() {
    final levels = ['Subtle', 'Balanced', 'Dynamic'];
    showCupertinoModalPopup(
      context: context,
      builder: (_) => Container(
        height: 250,
        color: const Color(0xFFFDFBFF),
        child: Column(
          children: [
            SizedBox(
              height: 190,
              child: CupertinoPicker(
                itemExtent: 32,
                scrollController: FixedExtentScrollController(
                  initialItem: levels.indexOf(_animationLevel),
                ),
                onSelectedItemChanged: (index) {
                  setState(() {
                    _animationLevel = levels[index];
                  });
                  _saveSettings();
                },
                children: levels.map((l) => Text(l, style: const TextStyle(color: Color(0xFF4E4E52)))).toList(),
              ),
            ),
            CupertinoButton(
              child: const Text('Done'),
              onPressed: () => Navigator.of(context).pop(),
            )
          ],
        ),
      ),
    );
  }

  Future<void> _resetAllData() async {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Reset All Data'),
        content: const Text('Are you sure you want to delete all saved memories and settings? This cannot be undone.'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () async {
              final prefs = Provider.of<SharedPreferencesService>(context, listen: false);
              await prefs.resetAllData();
              if (mounted) {
                Navigator.of(context).pop();
                // Optionally reload or navigate to home
                showCupertinoDialog(
                  context: context,
                  builder: (_) => CupertinoAlertDialog(
                    title: const Text('Reset Complete'),
                    content: const Text('All data has been cleared.'),
                    actions: [
                      CupertinoDialogAction(
                        child: const Text('OK'),
                        onPressed: () {
                           Navigator.of(context).pop();
                           _loadSettings();
                        },
                      )
                    ],
                  )
                );
              }
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF7F9FF),
      child: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text('Settings'),
            backgroundColor: Color(0xFFF7F9FF),
            border: null,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 10, bottom: 10),
                    child: Text('PREFERENCES', style: TextStyle(color: Color(0xFF4E4E52), fontWeight: FontWeight.bold)),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDFBFF),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFB9D9F5).withOpacity(0.1),
                          blurRadius: 10,
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildSettingItem(
                          'Appearance Mode',
                          _appearanceMode,
                          _showAppearancePicker,
                        ),
                        Container(height: 1, color: const Color(0xFFF7F9FF)),
                        _buildSettingItem(
                          'Animation Level',
                          _animationLevel,
                          _showAnimationPicker,
                        ),
                        Container(height: 1, color: const Color(0xFFF7F9FF)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Haptic Feedback', style: TextStyle(color: Color(0xFF4E4E52), fontSize: 16)),
                              CupertinoSwitch(
                                value: _hapticFeedback,
                                activeColor: const Color(0xFFF6C9D7),
                                onChanged: (val) {
                                  setState(() {
                                    _hapticFeedback = val;
                                  });
                                  _saveSettings();
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  const Padding(
                    padding: EdgeInsets.only(left: 10, bottom: 10),
                    child: Text('DATA', style: TextStyle(color: Color(0xFF4E4E52), fontWeight: FontWeight.bold)),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDFBFF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      onPressed: _resetAllData,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(CupertinoIcons.delete, color: CupertinoColors.destructiveRed),
                          SizedBox(width: 10),
                          Text(
                            'Reset All Data',
                            style: TextStyle(color: CupertinoColors.destructiveRed, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 60),

                  // About Section
                  const Center(
                    child: Column(
                      children: [
                        Icon(CupertinoIcons.heart_fill, color: Color(0xFFF6C9D7), size: 40),
                        SizedBox(height: 10),
                        Text(
                          'Baby Frame AI',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4E4E52), fontSize: 18),
                        ),
                        Text(
                          'Precious Memory Frame Creator',
                          style: TextStyle(color: CupertinoColors.systemGrey, fontSize: 12),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Version 1.0.0',
                          style: TextStyle(color: CupertinoColors.systemGrey, fontSize: 12),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSettingItem(String title, String value, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: const Color(0x00000000), // make full area tappable
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(color: Color(0xFF4E4E52), fontSize: 16)),
            Row(
              children: [
                Text(value, style: const TextStyle(color: CupertinoColors.systemGrey)),
                const SizedBox(width: 5),
                const Icon(CupertinoIcons.chevron_right, color: CupertinoColors.systemGrey, size: 16),
              ],
            )
          ],
        ),
      ),
    );
  }
}
