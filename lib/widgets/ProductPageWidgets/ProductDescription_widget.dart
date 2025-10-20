import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controller/ProductController.dart';

class ProductDescriptionWidget extends StatelessWidget {
  const ProductDescriptionWidget({super.key});


  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.find<ProductController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Titlu secțiune
          Text(
            "Course Details",
            style: const TextStyle(
              fontFamily: "Plus Jakarta Sans",
              fontSize: 18,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.05,
              color: Color(0xFF00707E), // culoare similară cu titlul din imagine
            ),
          ),

          const SizedBox(height: 6),

          // Descriere curs
          RichText(
            textAlign: TextAlign.justify,
            text: TextSpan(
              children: [
                TextSpan(
                  text: controller.product.description,
                  style: const TextStyle(
                    fontFamily: "Plus Jakarta Sans",
                    fontSize: 11,
                    height: 1.5,
                    letterSpacing: 0.01,
                    color: Color(0xFF6c6c6c),
                    fontWeight: FontWeight.w400,
                  ),
                ),

                const TextSpan(text: " "),
                TextSpan(
                  text: "Read More…",
                  style: const TextStyle(
                    fontFamily: "Plus Jakarta Sans",
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF00707E),
                  ), // îl poți înlocui cu un TapGestureRecognizer dacă vrei click
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
