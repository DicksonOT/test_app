import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_test_app/pages/login_page.dart';
import 'package:my_test_app/pages/onboarding_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: .center,
              children: [
              Lottie.asset(
                        'assets/lotties/home.json',
                        height: 300,
                        width: 300,
                        fit: BoxFit.cover,
                      ),
                
                const SizedBox(height: 10,),
          
              FittedBox(
                child: Text('My App',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                ),
              ),
          
              const SizedBox(height: 20,),
          
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: 
                  (context) => OnboardingPage(),),
              );}, child: Text('Get Started',
              style: TextStyle(
                fontSize: 16,
              ),
              )),
          
              const SizedBox(height: 10,),
          
              TextButton(
                onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: 
                  (context) => LoginPage(title: 'Login',),),
              );}, child: Text('Login',
              style: TextStyle(
                fontSize: 16,
              )))
              ],
            ),
          ),
        ),
      ),
    );
  }
}