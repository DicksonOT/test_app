import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return     
    Stack(
      alignment: .center,
      children: [
        Hero(
        tag: 'hero1',
        child: ClipRRect(
          borderRadius: .circular(20),
          child: Image.asset('assets/images/bg.jpg',
          color: Colors.teal,
          colorBlendMode: BlendMode.darken,
          ),
        ),
      ),
      FittedBox(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 50,
                    ),
                  ),
                ),
      ],
    );
  }
}
