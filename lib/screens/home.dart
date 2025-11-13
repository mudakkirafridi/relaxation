import 'package:flutter/material.dart';
import 'dart:async';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Color> _colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.white,
  ];

  int _currentIndex = 0;
  Color _currentColor = Colors.red;

  @override
  void initState() {
    super.initState();
    // Change color every 3 seconds
    Timer.periodic(const Duration(seconds: 3), (timer) {
      setState(() {
        _currentIndex = (_currentIndex + 1) % _colors.length;
        _currentColor = _colors[_currentIndex];
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(seconds: 2),
      color: _currentColor,
      child: const Scaffold(
        backgroundColor: Colors.transparent, // Scaffold uses container color
        body: Center(
          child: Text(
            'Relax',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          ),
        ),
      ),
    );
  }
}
