import 'package:flutter/cupertino.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../list_item/ContinueWatching/continueWatchingProduct_list_item.dart';
import '../../resources/app_icons.dart';


class ContinueWatchingProductWidget extends StatelessWidget {
  const ContinueWatchingProductWidget({super.key, required this.item});

  final ContinueWatchingProductListItem item;

  @override
  Widget build(BuildContext context) {

    return Center(
      child: Container(
        width: 333,
        padding: const EdgeInsets.all(10),

        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD9D9D9)),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.25),
              offset: const Offset(0, 2),
              blurRadius: 6,
              spreadRadius: 0,
            ),
          ],
        ),


        child: Row(

          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Stack(
                children: [
                  Image.network(
                    item.viewedproduct.imageURL,
                    width: 87,
                    height: 58,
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
                  Container(
                    width: 87,
                    height: 58,
                    decoration: BoxDecoration(
                      color: Color(0x5900707E),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            Expanded(

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 2),

                  Text(
                    item.viewedproduct.nameProduct,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      letterSpacing: 0.02,
                      color: Color(0xFF00434C),
                      height: 1.1,
                    ),
                  ),

                  Text(
                    item.viewedproduct.authorProduct,
                    style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 7,
                        letterSpacing: 0.02,
                        color: Color(0xFF00707E)),
                  ),

                  const SizedBox(height: 2),

                  Row(
                    children: [
                      AppIcons.starIcon,
                      const SizedBox(width: 1),
                      Text(
                        item.viewedproduct.ratingProduct.toStringAsFixed(1),
                        style: const TextStyle(
                            fontSize: 6,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF00707E)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 2),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 6,
                            decoration: BoxDecoration(
                              color: Color(0xFFD9D9D9),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          Container(
                            height: 6,

                            width: item.viewedproduct.progressProduct * MediaQuery.of(context).size.width * 0.5,
                            decoration: BoxDecoration(
                              color: Color(0xFF00707E),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "${(item.viewedproduct.progressProduct * 100).toInt()}% Completed",
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 6,
                            letterSpacing: 0.02,
                            color: Color(0xFF6c6c6c),
                          ),
                        ),
                      ),
                    ],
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