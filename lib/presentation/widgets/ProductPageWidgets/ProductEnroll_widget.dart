import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/ProductController.dart';
import 'ProductSkills_widget.dart';
// importă widget-ul skill

class ProductEnrollWidget extends StatelessWidget {
  const ProductEnrollWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.find<ProductController>();

    return Padding(
      padding: const EdgeInsets.only(left: 0, top: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          const SizedBox(height: 20),

// Buton centrat și dimensiuni fixe
          Center(
            child: SizedBox(
              width: 320,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Acțiune pentru înrolare
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00707E),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0, // Fără umbră
                ),
                child: const Text(
                  'ENROLL NOW',
                  style: TextStyle(

                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.02,
                    color: Color(0xffd9eff2),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

// Text centrat
          Center(
            child: TextButton(
              onPressed: () {
                // Acțiune pentru trial gratuit
              },
              child: Text(
                'Start your 7-day free Trial',
                style: TextStyle(
                  color: Colors.grey[700],
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.grey[700],
                  fontSize: 14,
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
