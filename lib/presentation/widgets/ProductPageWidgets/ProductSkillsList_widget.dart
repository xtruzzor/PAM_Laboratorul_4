import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/ProductController.dart';
import 'ProductSkills_widget.dart';
 // importă widget-ul skill

class ProductSkillsListWidget extends StatelessWidget {
  const ProductSkillsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.find<ProductController>();

    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Skills",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00434C),
            ),
          ),
          const SizedBox(height: 8), // spațiu între titlu și skill-uri

          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.start,
            children: controller.product.skills
                .map((s) => ProductSkillWidget(skill: s))
                .toList(),
          ),
          const SizedBox(height: 20),

        ],
      ),
    );
  }
}
