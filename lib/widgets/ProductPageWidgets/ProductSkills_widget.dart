
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab2/resources/app_icons.dart';

import '../../controller/ProductController.dart';

class ProductSkillWidget extends StatelessWidget {
  final String skill;
  const ProductSkillWidget({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF000000).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        skill,
        style: const TextStyle(
          color: Color(0xFF00434c),
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.05
        ),
      ),
    );
  }
}
