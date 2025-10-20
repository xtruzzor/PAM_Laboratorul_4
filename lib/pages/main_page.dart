import 'package:flutter/material.dart';
import 'package:lab2/list_item/Category/category_list_item.dart';
import 'package:lab2/list_item/ContinueWatching/continueWatchingProduct_list_item.dart';
import 'package:lab2/list_item/ContinueWatching/continueWatching_carousel_list_item.dart';
import 'package:lab2/list_item/product_list_item.dart';
import 'package:lab2/list_item/search_bar_list_item.dart';
import 'package:lab2/list_item/suggestions_carousel_item.dart';
import 'package:lab2/list_item/topCourses_carousel_item.dart';
import 'package:lab2/list_item/welcome_bar_list_item.dart';
import 'package:lab2/model/product.dart';
import 'package:lab2/model/viewedProduct.dart';
import 'package:lab2/controller/MainController.dart';
import 'package:get/get.dart';
import 'package:lab2/widgets/Category/categoryList_widget.dart';
import 'package:lab2/widgets/ContinueWatching/continueWatchingProduct_widget.dart';
import 'package:lab2/widgets/ContinueWatching/carouselContinueWatching_widget.dart';
import 'package:lab2/widgets/search_bar_widget.dart';
import 'package:lab2/widgets/welcome_bar_widget.dart';
import '../list_item/Category/categories_carousel_item.dart';
import '../widgets/Category/carouselCategories_widget.dart';
import '../widgets/carouselSuggestionsProduct_widget.dart';
import '../widgets/carouselTopCoursers_widget.dart';

class MyHomePage extends StatefulWidget{
  const MyHomePage({super.key});

  @override
  State<StatefulWidget> createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  final MainController controller = Get.put(MainController());

  @override
  void initState() {
    super.initState();
    controller.loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Obx(() => ListView.builder(
          itemCount: controller.items.length,
          padding: const EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 16),
          itemBuilder: (BuildContext context, int index) {
            var item = controller.items[index];
            if (item is WelcomeBarListItem) {
              return WelcomeBarWidget(item: item);
            } else if (item is SearchBarListItem) {
              return SearchBarWidget(item: item);
            } else if (item is ContinueWatchingCarouselListItem) {
              return CarouselContinueWatchingWidget(item: item);
            } else if (item is CategoriesCarouselItem) {
              return CarouselCategoriesWidget(item: item);
            } else if (item is SuggestionsCarouselItem) {
              return CarouselSuggestionsProductWidget(item: item);
            } else if (item is TopCoursesCarouselItem) {
              return CarouselTopCoursersWidget(item: item);
            } else {
              return const SizedBox.shrink();
            }
          },
        )),
      ),
    );
  }
}
