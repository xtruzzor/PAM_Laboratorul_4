import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../widgets/ProductPageWidgets/ProductDescription_widget.dart';
import '../widgets/ProductPageWidgets/ProductDetails_widget.dart';
import '../widgets/ProductPageWidgets/ProductEnroll_widget.dart';
import '../widgets/ProductPageWidgets/ProductHeader_widget.dart';
import '../widgets/ProductPageWidgets/ProductInfo_widget.dart';
import '../widgets/ProductPageWidgets/ProductSkillsList_widget.dart';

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
