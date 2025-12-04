import 'package:flutter/material.dart';

import '../../list_item/Category/category_list_item.dart';


class CategoryListWidget extends StatelessWidget {
  const CategoryListWidget({super.key, required this.item});

  final CategoryListItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 6, 6),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: 110,
          height: 32,
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: const Color(0xFF00707E),
              width: 0.95,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            item.category.nameCategory,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'var(--font-family)',
              fontWeight: FontWeight.w600,
              fontSize: 11,
              letterSpacing: 0.05,
              color: Color(0xFF00434C),
              height: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}
