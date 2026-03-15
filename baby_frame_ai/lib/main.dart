import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'services/shared_preferences_service.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<SharedPreferencesService>(
          create: (_) => SharedPreferencesService(),
        ),
      ],
      child: const BabyFrameApp(),
    ),
  );
}

class BabyFrameApp extends StatelessWidget {
  const BabyFrameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Baby Frame AI',
      theme: CupertinoThemeData(
        primaryColor: Color(0xFFF6C9D7), // Pastel Pink
        scaffoldBackgroundColor: Color(0xFFF7F9FF), // Soft Cloud
        barBackgroundColor: Color(0xFFFDFBFF), // Baby Powder
        textTheme: CupertinoTextThemeData(
          primaryColor: Color(0xFF4E4E52), // Warm Gray
          textStyle: TextStyle(
            color: Color(0xFF4E4E52),
            fontFamily: '.SF Pro Text',
          ),
          navLargeTitleTextStyle: TextStyle(
            color: Color(0xFF4E4E52),
            fontSize: 34,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.41,
          ),
        ),
      ),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
