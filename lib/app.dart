import 'package:bloc_counter/pages/counter_page.dart';
import 'package:flutter/material.dart';

/// Root widget for the counter application.
///
/// Keeping MaterialApp configuration here makes the app shell reusable in tests
/// and keeps feature screens focused on their own UI and state handling.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BLoC Counter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const CounterPage(),
    );
  }
}
