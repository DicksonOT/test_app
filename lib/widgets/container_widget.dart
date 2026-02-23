import 'package:flutter/material.dart';
import 'package:my_test_app/data/constants.dart';

class ContainerWidget extends StatelessWidget {
  const ContainerWidget({super.key, required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(title, style: KTextStyles.titleTealText),
              Text(
                description,
                style: KTextStyles.descriptionText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
