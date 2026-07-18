import 'package:flutter/material.dart';

class LoopInApp extends StatelessWidget {
  const LoopInApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LoopIn',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Center(child: Text('LoopIn')),
    );
  }
}
