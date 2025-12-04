import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../controller/ProductController.dart';
import '../list_item/product_list_item.dart';
import '../pages/ProductPage.dart';
import '../resources/app_icons.dart';

class ProductWidget extends StatefulWidget {
  const ProductWidget({super.key, required this.item});

  final ProductListItem item;

  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  bool isBookmarked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (Get.isRegistered<ProductController>()) {
          Get.delete<ProductController>();
        }
        Get.put(ProductController(widget.item.product));
        Get.to(() => const ProductPage());
      },
      child: Container(
        width: 130,
        height: 152,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: const Color(0xffffffff),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                  child: Image.network(
                    widget.item.product.imageURL,
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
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
                ),


                Positioned(
                  top: 6,
                  right: 6,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isBookmarked = !isBookmarked;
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
              ],
            ),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Text(
                widget.item.product.nameProduct,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  letterSpacing: 0.02,
                  color: Color(0xFF00434C),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Text(
                widget.item.product.authorProduct,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w500,
                  fontSize: 8,
                  color: Color(0xFF00707E),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: Row(
                children: [
                  AppIcons.starIcon,
                  const SizedBox(width: 2),
                  Text(
                    widget.item.product.ratingProduct.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 6,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF00707E),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
