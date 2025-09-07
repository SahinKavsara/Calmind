

import 'package:flutter/material.dart';

class Breathing1Page extends StatelessWidget {
  const Breathing1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Nefes Egzersizi',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}