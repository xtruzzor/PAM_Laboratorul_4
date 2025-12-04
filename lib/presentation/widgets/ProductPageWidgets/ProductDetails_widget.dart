import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';


import '../../controller/ProductController.dart';
import '../../resources/app_icons.dart';

class ProductDetailsWidget extends StatelessWidget {
  const ProductDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.find<ProductController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Titlu produs
          Text(
            controller.product.nameProduct,
            style: const TextStyle(
              fontFamily: "Plus Jakarta Sans",
              fontSize: 25,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.02,
              color: Color(0xFF00434C),
            ),
          ),

          // Autor produs
          Text(
            controller.product.authorProduct,
            style: const TextStyle(
              fontFamily: "Plus Jakarta Sans",
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.02,
              color: Color(0xFF00707E),
            ),
          ),

          // Studenți + Preț (în dreapta)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // --- STÂNGA: Studenți înscriși ---
                Row(
                  children: [
                    AppIcons.studentsIcon,
                    const SizedBox(width: 4),
                    Text(
                      '${formatStudents(controller.product.studentsEnrolled)} students already enrolled',
                      style: const TextStyle(
                        fontFamily: "Plus Jakarta Sans",
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.02,
                        color: Color(0xFF00707E),
                      ),
                    ),
                  ],
                ),

                // --- DREAPTA: Preț ---
                Text(
                  "${controller.product.priceProduct.toStringAsFixed(2)}\$",
                  style: const TextStyle(
                    fontFamily: "Plus Jakarta Sans",
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF00707E),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String formatStudents(double number) {
  if (number >= 1000000) {
    return '${(number / 1000000).toStringAsFixed(1)}M';
  } else if (number >= 1000) {
    return '${(number / 1000).toStringAsFixed(1)}k';
  } else {
    return number.toStringAsFixed(0);
  }
}