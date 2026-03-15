import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/shared_preferences_service.dart';
import '../models/baby_frame_project_model.dart';
import 'production_screen.dart';
import 'history_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const _HomeContent(),
    const ProductionScreen(),
    const HistoryScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        activeColor: const Color(0xFFF6C9D7), // Pastel Pink
        inactiveColor: const Color(0xFFB9D9F5), // Baby Blue
        backgroundColor: const Color(0xFFFDFBFF).withOpacity(0.9), // Baby Powder
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.add_circled),
            label: 'Create',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.clock),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.settings),
            label: 'Settings',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        return CupertinoTabView(
          builder: (context) => _screens[index],
        );
      },
    );
  }
}

class _HomeContent extends StatefulWidget {
  const _HomeContent();

  @override
  State<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> {
  BabyFrameProject? _lastProject;

  @override
  void initState() {
    super.initState();
    _loadLastProject();
  }

  Future<void> _loadLastProject() async {
    final prefs = Provider.of<SharedPreferencesService>(context, listen: false);
    final project = await prefs.getLastProject();
    setState(() {
      _lastProject = project;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF7F9FF), // Soft Cloud
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Baby Frame Studio'),
            backgroundColor: const Color(0xFFF7F9FF).withOpacity(0.9),
            border: null,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Create adorable baby memories.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF4E4E52), // Warm Gray
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Hero Card
                  _buildHeroCard(context),

                  const SizedBox(height: 30),

                  // Quick Actions
                  Row(
                    children: [
                      Expanded(
                        child: CupertinoButton(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          color: const Color(0xFFF6C9D7), // Pastel Pink
                          borderRadius: BorderRadius.circular(20),
                          onPressed: () {
                            Navigator.of(context).push(
                              CupertinoPageRoute(builder: (_) => const ProductionScreen()),
                            );
                          },
                          child: const Text(
                            'Create New Frame',
                            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4E4E52)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: CupertinoButton(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          color: const Color(0xFFB9D9F5), // Baby Blue
                          borderRadius: BorderRadius.circular(20),
                          onPressed: () {
                             Navigator.of(context).push(
                              CupertinoPageRoute(builder: (_) => const HistoryScreen()),
                            );
                          },
                          child: const Text(
                            'View History',
                            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4E4E52)),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  const Text(
                    'Inspiration',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4E4E52),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Inspiration Carousel
                  SizedBox(
                    height: 150,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildInspirationCard('👶 Cute Cartoon', const Color(0xFFF6C9D7)),
                        _buildInspirationCard('🌸 Floral Baby', const Color(0xFFCBEAD7)),
                        _buildInspirationCard('☁️ Dream Cloud', const Color(0xFFB9D9F5)),
                        _buildInspirationCard('🎂 Birthday Baby', const Color(0xFFDCCCF4)),
                        _buildInspirationCard('👑 Princess Baby', const Color(0xFFF6C9D7)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    if (_lastProject == null) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFFDFBFF), // Baby Powder
          borderRadius: BorderRadius.circular(34),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFB9D9F5).withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: const Center(
          child: Text('No previous frames yet. Start creating!'),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFFDFBFF),
            const Color(0xFFF7F9FF),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(34),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFDCCCF4).withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Last Project',
                style: TextStyle(
                  color: Color(0xFFB9D9F5),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Icon(CupertinoIcons.heart_fill, color: const Color(0xFFF6C9D7), size: 18),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            _lastProject!.frameStyle,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4E4E52),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Theme: ${_lastProject!.theme}',
            style: TextStyle(
              fontSize: 14,
              color: const Color(0xFF4E4E52).withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFCBEAD7), // Mint Pastel
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  'Cute Score: ${_lastProject!.cuteScore.toStringAsFixed(1)}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4E4E52),
                  ),
                ),
              ),
              const Spacer(),
              CupertinoButton(
                padding: EdgeInsets.zero,
                child: const Text(
                  'Continue Creating',
                  style: TextStyle(
                    color: Color(0xFFF6C9D7),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                   Navigator.of(context).push(
                    CupertinoPageRoute(builder: (_) => const ProductionScreen()),
                  );
                },
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildInspirationCard(String title, Color bgColor) {
    return GestureDetector(
      onTap: () {
         Navigator.of(context).push(
          CupertinoPageRoute(builder: (_) => const ProductionScreen()),
        );
      },
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          color: bgColor.withOpacity(0.3),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: bgColor.withOpacity(0.5), width: 2),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF4E4E52),
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
