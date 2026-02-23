import 'package:flutter/material.dart';
import 'package:my_test_app/data/notifier.dart';
import 'package:my_test_app/pages/welcome_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        SizedBox(height: 10),
        
        Center(
          child: CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage('assets/images/bg.jpg'),
          ),
        ),

        TextButton(
          onPressed: () {
            selectedPageNotifier.value = 0;
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => WelcomePage()),
            );
          },
          child: Text('Logout'),
        ),
      ],
    );
  }
}
