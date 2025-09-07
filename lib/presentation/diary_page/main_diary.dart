

import 'package:flutter/material.dart';

class DiaryMainPage extends StatelessWidget {
  const DiaryMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Günlük Ana Sayfa',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}