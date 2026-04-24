/*
 * @Author: Modacher Mahmud Rafi
 * @Date: 2026-04-25 02:21:22
 * @Email: work.rafi.mahmud@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        CommonText(
          text: 'HomeScreen',
          fontSize: 24,
          textColor: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ],
    );
  }
}
