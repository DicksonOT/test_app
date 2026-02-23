import 'package:flutter/material.dart';
import 'package:my_test_app/data/constants.dart';
import 'package:my_test_app/widgets/container_widget.dart';
import 'package:my_test_app/pages/courses_page.dart';
import 'package:my_test_app/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> titles = [
      KValues.basicLayout,
      KValues.cleanUI,
      KValues.fixBugs,
      KValues.keyConcepts,
    ];

    List<String> descriptions = [
      KValues.basicLayoutDescription,
      KValues.cleanUIDescription,
      KValues.fixBugsDescription,
      KValues.keyConceptsDescription,
    ];

    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CoursesPage(),
                ),
              );
            },
            child: HeroWidget(title: 'My Test App'),
          ),
          SizedBox(height: 10),
          ...List.generate(
            4,
            (index) => ContainerWidget(
              title: titles.elementAt(index),
              description: descriptions.elementAt(index),
            ),
          ),
        ],
      ),
    );
  }
}
