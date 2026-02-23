import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_test_app/data/classes/activity_class.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  late Future<Activity> _futureActivity;

  @override
  void initState() {
    super.initState();
    _futureActivity = getData();
  }

  Future<Activity> getData() async {
    final url = Uri.https('bored-api.appbrewery.com', '/random');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Activity.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to load activity')),
        );
      }
      throw Exception('Failed to load activity');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Courses')),
      body: FutureBuilder<Activity>(
        future: _futureActivity,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Shimmer(
              child: Container(
                height: double.infinity,
                width: double.infinity,
                
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (!snapshot.hasData) {
            return const Center(child: Text('No data found'));
          }

          final activity = snapshot.data!;

          return RefreshIndicator(
            onRefresh: () async {
              setState(() {
                _futureActivity = getData();
              });
            },
            child: ListView(
              padding: const EdgeInsets.all(8),
              children: [
                ListTile(
                  leading: const Icon(Icons.task_alt),
                  title: const Text('Activity'),
                  subtitle: Text(activity.activity),
                ),
                ListTile(
                  leading: const Icon(Icons.category),
                  title: const Text('Type'),
                  subtitle: Text(activity.type),
                ),
                ListTile(
                  leading: const Icon(Icons.group),
                  title: const Text('Participants'),
                  subtitle: Text('${activity.participants}'),
                ),
                ListTile(
                  leading: const Icon(Icons.percent),
                  title: const Text('Availability'),
                  subtitle: Text(activity.availability.toString()),
                ),
                ListTile(
                  leading: const Icon(Icons.attach_money),
                  title: const Text('Price'),
                  subtitle: Text(activity.price.toString()),
                ),
                ListTile(
                  leading: const Icon(Icons.accessible),
                  title: const Text('Accessibility'),
                  subtitle: Text(activity.accessibility),
                ),
                ListTile(
                  leading: const Icon(Icons.timer),
                  title: const Text('Duration'),
                  subtitle: Text(activity.duration),
                ),
                ListTile(
                  leading: const Icon(Icons.child_friendly),
                  title: const Text('Kid Friendly'),
                  subtitle: Text(activity.kidFriendly ? 'Yes 👶' : 'No 🚫'),
                ),
                ListTile(
                  leading: const Icon(Icons.link),
                  title: const Text('Link'),
                  subtitle: Text(activity.link),
                ),
                ListTile(
                  leading: const Icon(Icons.key),
                  title: const Text('Key'),
                  subtitle: Text(activity.key),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _futureActivity = getData();
                      });
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Get another activity'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}