import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab2/controller/ProductController.dart';
import 'package:lab2/widgets/ProductPageWidgets/ProductEnroll_widget.dart';
import 'package:lab2/widgets/ProductPageWidgets/ProductHeader_widget.dart';

import '../widgets/ProductPageWidgets/ProductDescription_widget.dart';
import '../widgets/ProductPageWidgets/ProductDetails_widget.dart';
import '../widgets/ProductPageWidgets/ProductInfo_widget.dart';
import '../widgets/ProductPageWidgets/ProductSkillsList_widget.dart';
import '../widgets/ProductPageWidgets/ProductSkills_widget.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: null,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductHeaderWidget(),
              ProductDetailsWidget(),
              ProductDescriptionWidget(),
              CourseInfoWidget(),
              ProductSkillsListWidget(),
              ProductEnrollWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
