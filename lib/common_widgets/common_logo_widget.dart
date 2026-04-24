/*
 * @Author: Modacher Mahmud Rafi
 * @Date: 2026-04-25 02:21:22
 * @Email: work.rafi.mahmud@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/gen/assets.gen.dart';

class CommonLogo extends StatelessWidget {
  const CommonLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonImage(src: Assets.images.appIcon.path, size: 80);
  }
}
