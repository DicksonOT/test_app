import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_test_app/data/constants.dart';
import 'package:my_test_app/widgets/widget_tree.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Column(
              children: [
                FittedBox(
                  // fit: BoxFit.cover,
                  child: Lottie.asset(
                    'assets/lotties/welcome.json',
                    height: 300,
                  ),
                ),

                SizedBox(height: 20),

                Text('To my app', style: KTextStyles.titleTealText),

                Text(
                  'This is a simple app to demonstrate the use of widgets',
                  style: KTextStyles.descriptionText,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => WidgetTree()),
                    );
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                  ),
                  child: Text('Next'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
