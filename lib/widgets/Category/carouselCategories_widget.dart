import 'package:flutter/material.dart';
import '../../list_item/Category/categories_carousel_item.dart';
import 'categoryList_widget.dart';
import 'package:lab2/resources/strings.dart';


class CarouselCategoriesWidget extends StatelessWidget {
  const CarouselCategoriesWidget({super.key, required this.item});

  final CategoriesCarouselItem item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                Strings.category,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.05,
                  color: Color(0XFF00434c),
                ),
              ),
              Text(
                'See all',
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w400,
                  fontSize: 10,
                  letterSpacing: 0.02,
                  decoration: TextDecoration.underline,
                  color: Color(0xFF6C6C6C),
                ),
              ),
            ],
          ),
        ),



        SizedBox(
          height: 50,
          child: ListView.builder(
            itemCount: item.categoriesList.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return CategoryListWidget(item: item.categoriesList[index]);
            },
          ),
        ),
      ],
    );
  }
}
