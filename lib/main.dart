import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'providers/temple_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/planner_provider.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // try {
  //   // TODO: Run 'flutterfire configure' to generate firebase_options.dart and import it here.
  //   // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //   await Firebase.initializeApp();
  // } catch (e) {
  //   debugPrint("Firebase initialization failed: $e. Using offline mode if possible.");
  // }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TempleProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => PlannerProvider()),
      ],
      child: const TempleApp(),
    ),
  );
}

class TempleApp extends StatelessWidget {
  const TempleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Temple Visit Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
          titleTextStyle: TextStyle(
            color: Colors.deepOrange, 
            fontSize: 20, 
            fontWeight: FontWeight.bold
          ),
          iconTheme: IconThemeData(color: Colors.deepOrange),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
