import 'package:flutter/material.dart';
import 'package:my_test_app/data/constants.dart';
import 'package:my_test_app/data/notifier.dart';
import 'package:my_test_app/pages/home_page.dart';
import 'package:my_test_app/pages/profile_page.dart';
import 'package:my_test_app/pages/settings_page.dart';
import 'package:my_test_app/widgets/navbar_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

List<Widget> pages = [
  HomePage(),
  ProfilePage(),
];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My App'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () async {
            final SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
            isDarkModeNotifier.value = !isDarkModeNotifier.value;
            await sharedPreferences.setBool(KConstants.themeModeKey, isDarkModeNotifier.value);
          }, 
          icon: ValueListenableBuilder(valueListenable: isDarkModeNotifier, 
          builder: (context, isDarkMode, child) {
            return Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode);
          },)
          ),
          IconButton(onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SettingsPage(title: 'Settings Passed',)));
          }, 
          icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ValueListenableBuilder(valueListenable: selectedPageNotifier, 
          builder: (context, selectedPage, child) {
            return pages.elementAt(selectedPage);
          },
          ),
        ),
      ),
      bottomNavigationBar: NavBar(),
    );
  }
}