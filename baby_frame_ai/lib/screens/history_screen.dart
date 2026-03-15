import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/shared_preferences_service.dart';
import '../models/baby_frame_project_model.dart';
import 'history_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<BabyFrameProject> _allProjects = [];
  List<BabyFrameProject> _filteredProjects = [];
  bool _isLoading = true;
  String _currentFilter = 'Most Recent';

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects() async {
    final prefs = Provider.of<SharedPreferencesService>(context, listen: false);
    final projects = await prefs.getProjects();
    setState(() {
      _allProjects = projects;
      _applyFilter();
      _isLoading = false;
    });
  }

  void _applyFilter() {
    List<BabyFrameProject> projects = List.from(_allProjects);

    if (_currentFilter == 'Highest Score') {
      projects.sort((a, b) => b.cuteScore.compareTo(a.cuteScore));
    } else if (_currentFilter == 'Most Recent') {
      projects.sort((a, b) => b.creationDate.compareTo(a.creationDate));
    } else if (_currentFilter == 'Frame Theme') {
      projects.sort((a, b) => a.theme.compareTo(b.theme));
    }

    setState(() {
      _filteredProjects = projects;
    });
  }

  void _showFilterOptions(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: const Text('Filter History'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() => _currentFilter = 'Most Recent');
              _applyFilter();
              Navigator.pop(context);
            },
            child: const Text('Most Recent'),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() => _currentFilter = 'Highest Score');
              _applyFilter();
              Navigator.pop(context);
            },
            child: const Text('Highest Score'),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() => _currentFilter = 'Frame Theme');
              _applyFilter();
              Navigator.pop(context);
            },
            child: const Text('Frame Theme'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          isDestructiveAction: true,
          child: const Text('Cancel'),
        ),
      ),
    );
  }

  Future<void> _deleteProject(String id) async {
    final prefs = Provider.of<SharedPreferencesService>(context, listen: false);
    await prefs.deleteProject(id);
    _loadProjects();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF7F9FF),
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Memory History'),
            backgroundColor: const Color(0xFFF7F9FF),
            border: null,
            trailing: CupertinoButton(
              padding: EdgeInsets.zero,
              child: const Icon(CupertinoIcons.line_horizontal_3_decrease),
              onPressed: () => _showFilterOptions(context),
            ),
          ),
          if (_isLoading)
            const SliverFillRemaining(
              child: Center(child: CupertinoActivityIndicator()),
            )
          else if (_filteredProjects.isEmpty)
            const SliverFillRemaining(
              child: Center(
                child: Text('No memories yet. Create one!'),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final project = _filteredProjects[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Dismissible(
                      key: Key(project.id),
                      direction: DismissDirection.endToStart,
                      onDismissed: (direction) {
                        _deleteProject(project.id);
                      },
                      background: Container(
                        padding: const EdgeInsets.only(right: 20),
                        alignment: Alignment.centerRight,
                        decoration: BoxDecoration(
                          color: CupertinoColors.destructiveRed,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(CupertinoIcons.delete, color: CupertinoColors.white),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute(
                              builder: (_) => HistoryDetailScreen(
                                project: project,
                                onDelete: () => _deleteProject(project.id),
                              ),
                            ),
                          ).then((_) => _loadProjects());
                        },
                        child: Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDFBFF),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFB9D9F5).withValues(alpha: 0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF6C9D7).withValues(alpha: 0.3),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: const Icon(CupertinoIcons.photo, color: Color(0xFFF6C9D7)),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      project.frameStyle,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: Color(0xFF4E4E52),
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      project.theme,
                                      style: TextStyle(
                                        color: const Color(0xFF4E4E52).withValues(alpha: 0.7),
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFCBEAD7),
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: Text(
                                            'Score: ${project.cuteScore}',
                                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
                childCount: _filteredProjects.length,
              ),
            ),
        ],
      ),
    );
  }
}
