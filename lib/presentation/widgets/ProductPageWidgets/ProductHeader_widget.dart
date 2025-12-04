import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';


import '../../controller/ProductController.dart';
import '../../resources/app_icons.dart';

class ProductHeaderWidget extends StatefulWidget {
  const ProductHeaderWidget({super.key});

  @override
  State<ProductHeaderWidget> createState() => _ProductHeaderWidgetState();
}

class _ProductHeaderWidgetState extends State<ProductHeaderWidget> {
  bool isBookmarked = false; // mutăm variabila aici

  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.find<ProductController>();



    return Stack(
      children: [
        // Imaginea principală
        Image.network(
          controller.product.imageURL,
          fit: BoxFit.cover,
          width: double.infinity,
          height: 177,
          alignment: Alignment.topLeft,
          errorBuilder: (context, error, stackTrace) {
            // fallback dacă imaginea nu există
            return Container(
              width: 87,
              height: 58,
              color: Color(0xFF808080),
              child: AppIcons.imageBroken,
            );
          },
        ),

        // Gradientul
        Container(
          width: double.infinity,
          height: 177,
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0.0, 0.0028), // corespunde la 50% 50.28%
              radius: 1,                 // 84.18%
              colors: [
                Color.fromRGBO(1, 134, 111, 0.38), // rgba(1,134,151,0.38)
                Color(0xff00434c),                 // #00434c
              ],
              stops: [0.0, 1.0],
            ),
          ),
        ),

        // Butonul de back
        Padding(
          padding: const EdgeInsets.only(top: 10, left: 10),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),

        // Butonul de bookmark
        Positioned(
          top: 20,
          right: 30,
          child: GestureDetector(
            onTap: () {
              setState(() {
                isBookmarked = !isBookmarked; // schimbă starea
              });
            },
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: isBookmarked
                  ? AppIcons.bookmarkSelect
                  : AppIcons.bookmark,
            ),
          ),
        ),

        // Iconița de play
        Positioned.fill(
          child: Center(
            child: AppIcons.playIcon, // fără Icon()
          ),
        ),
      ],
    );
  }
}
