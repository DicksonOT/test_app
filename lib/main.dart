import 'package:flutter/material.dart';
import 'package:my_test_app/data/constants.dart';
import 'package:my_test_app/data/notifier.dart';
import 'package:my_test_app/pages/welcome_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.

  @override
  void initState() {
    // TODO: implement initState
    getThemeMode();
    super.initState();
  }

  void getThemeMode() async {
    final SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    bool? repeat = sharedPreferences.getBool(KConstants.themeModeKey);
    isDarkModeNotifier.value = repeat ?? false;
  }
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: isDarkModeNotifier,
     builder: (context, isDarkMode, child) {
       return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: isDarkMode ? Brightness.dark : Brightness.light,
        ),
      ),
      home: WelcomePage(),
       );
     });
  }
}
