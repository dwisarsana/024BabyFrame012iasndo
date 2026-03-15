import 'package:flutter/cupertino.dart';
import '../models/baby_frame_project_model.dart';

class HistoryDetailScreen extends StatelessWidget {
  final BabyFrameProject project;
  final VoidCallback onDelete;

  const HistoryDetailScreen({
    super.key,
    required this.project,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF7F9FF),
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Memory Detail'),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Preview Image mock
                Container(
                  width: 300,
                  height: 350,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDFBFF),
                    borderRadius: BorderRadius.circular(34),
                    border: Border.all(color: const Color(0xFFDCCCF4), width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFB9D9F5).withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(CupertinoIcons.photo_on_rectangle, size: 60, color: Color(0xFFF6C9D7)),
                        const SizedBox(height: 10),
                        Text(
                          project.frameStyle,
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4E4E52)),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Details Container
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDFBFF),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFF6C9D7).withOpacity(0.2),
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildDetailRow('Frame Style', project.frameStyle),
                      const Divider(height: 20, color: Color(0xFFF7F9FF)),
                      _buildDetailRow('Theme', project.theme),
                      const Divider(height: 20, color: Color(0xFFF7F9FF)),
                      _buildDetailRow('Sticker', project.sticker),
                      const Divider(height: 20, color: Color(0xFFF7F9FF)),
                      _buildDetailRow('Effect', project.effect),
                      const Divider(height: 20, color: Color(0xFFF7F9FF)),
                      _buildDetailRow('Design Score', '${project.cuteScore}'),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Actions
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton.filled(
                    onPressed: () {
                      // Mock recreate
                      Navigator.of(context).pop();
                    },
                    child: const Text('Recreate Frame'),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: CupertinoColors.destructiveRed.withOpacity(0.1),
                    onPressed: () {
                      onDelete();
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      'Delete Memory',
                      style: TextStyle(color: CupertinoColors.destructiveRed, fontWeight: FontWeight.bold),
                    ),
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

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(color: Color(0xFF4E4E52), fontWeight: FontWeight.w500),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(color: Color(0xFF4E4E52), fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

class Divider extends StatelessWidget {
  final double height;
  final Color color;

  const Divider({super.key, required this.height, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: EdgeInsets.symmetric(vertical: height / 2),
      color: color,
    );
  }
}
