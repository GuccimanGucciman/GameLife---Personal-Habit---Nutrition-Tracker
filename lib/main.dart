import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'src/core/services/notification_service.dart';
import 'src/features/tasks/presentation/screens/tasks_screen.dart';
import 'src/features/settings/data/settings_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final notificationService = NotificationService();
  await notificationService.init();
  await notificationService.scheduleDailyNotification();
  
  await HomeWidget.setAppGroupId("group.altuHomeWidget");
  
  final prefs = await SharedPreferences.getInstance();
  
  runApp(ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      settingsRepositoryProvider.overrideWith((ref) => SettingsRepository(prefs)),
    ],
    child: const GameLifeApp(),
  ));
}

class GameLifeApp extends StatelessWidget {
  const GameLifeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GameLife',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
        fontFamily: 'Jersey10',
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00FF00), // Retro Green
          onPrimary: Colors.black,
          secondary: Color(0xFFFF00FF), // Retro Magenta
          onSecondary: Colors.black,
          surface: Color(0xFF1A1A1A),
          onSurface: Colors.white,
          error: Colors.redAccent,
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF222222),
          shape: BeveledRectangleBorder(
              side: BorderSide(color: Color(0xFF444444), width: 2)
          ), // Angled/Sharp corners
          margin: EdgeInsets.all(4),
          
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          shape: Border(bottom: BorderSide(color: Color(0xFF333333), width: 2)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00FF00),
            foregroundColor: Colors.black,
            shape: const BeveledRectangleBorder(), // Sharp
            elevation: 0,
            textStyle: const TextStyle(fontFamily: 'Jersey10', fontSize: 20),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF00FF00),
          foregroundColor: Colors.black,
          shape: BeveledRectangleBorder(),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF111111),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFF00FF00)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFF444444)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFF00FF00), width: 2),
          ),
          labelStyle: TextStyle(color: Colors.white70),
        ),
        dialogTheme: const DialogThemeData(
          backgroundColor: Color(0xFF222222),
          shape: BeveledRectangleBorder(
              side: BorderSide(color: Color(0xFF444444), width: 2)),
        ),
        sliderTheme: const SliderThemeData(
          activeTrackColor: Color(0xFF00FF00),
          inactiveTrackColor: Color(0xFF333333),
          thumbColor: Color(0xFF00FF00),
          overlayColor: Color(0x3300FF00),
          thumbShape: RoundSliderThumbShape(enabledThumbRadius: 0),
          trackHeight: 16,
        ),
      ),
      home: const TasksScreen(),
    );
  }
}
