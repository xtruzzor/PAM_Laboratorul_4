// main_controller.dart
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../data/data_service.dart';
import '../../domain/entities/category.dart' as model;
import '../../domain/entities/product.dart';


import '../../domain/entities/user.dart';
import '../../domain/entities/viewedProduct.dart';
import '../list_item/Category/categories_carousel_item.dart';
import '../list_item/Category/category_list_item.dart';
import '../list_item/ContinueWatching/continueWatchingProduct_list_item.dart';
import '../list_item/ContinueWatching/continueWatching_carousel_list_item.dart';
import '../list_item/list_item.dart';
import '../list_item/product_list_item.dart';
import '../list_item/search_bar_list_item.dart';
import '../list_item/suggestions_carousel_item.dart';
import '../list_item/topCourses_carousel_item.dart';
import '../list_item/welcome_bar_list_item.dart';

class MainController extends GetxController {
  RxList<ListItem> items = RxList();
  final DataService _dataService = DataService();  // <<< INSTANȚĂ A SERVICIULUI

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {
      final feedData = await _dataService.fetchFeedData();
      final detailData = await _dataService.fetchFeedDetailData();

      if (feedData == null || detailData == null) {
        if (kDebugMode) print('[MainController] Error fetching API data');
        return;
      }

      items.clear();

      // ----- User -----
      final userRaw = feedData['user'];
      if (userRaw != null) {
        items.add(WelcomeBarListItem(user: User(name: userRaw['name'] ?? 'Unknown')));
      }

      items.add(SearchBarListItem());

      // ----- Continue Watching -----
      final viewedListRaw = feedData['continueWatching'] as List<dynamic>?;
      if (viewedListRaw != null) {
        final viewedList = viewedListRaw.map((e) {
          return ContinueWatchingProductListItem(
            viewedproduct: ViewedProduct(
              nameProduct: e['title'] ?? 'Unknown',
              authorProduct: e['institute'] ?? '',
              imageURL: e['image'] ?? '',
              progressProduct: (e['progress'] as num?)?.toDouble() ?? 0.0,
              ratingProduct: (e['rating'] as num?)?.toDouble() ?? 0.0,
            ),
          );
        }).toList();
        items.add(ContinueWatchingCarouselListItem(viewedList: viewedList));
      }

      // ----- Categories -----
      final categoriesRaw = feedData['categories'] as List<dynamic>?;
      if (categoriesRaw != null) {
        final catItems = categoriesRaw.map((e) {
          return CategoryListItem(
              category: model.Category(nameCategory: e['name'] ?? 'Unknown'));
        }).toList();
        items.add(CategoriesCarouselItem(categoriesList: catItems));
      }

      // ----- Suggestions -----
      final courseMain = detailData['course'];

      final relatedRaw = courseMain['relatedCourses'] as List<dynamic>?;
      if (relatedRaw != null && courseMain != null) {
        final relatedItems = relatedRaw.map((e) {
          return ProductListItem(
            product: Product(
              nameProduct: e['title'] ?? 'Unknown',
              authorProduct: e['institute'] ?? '',
              ratingProduct: (e['rating'] as num?)?.toDouble() ?? 0.0,
              imageURL: e['image'] ?? '',
              priceProduct: (e['price'] as num?)?.toDouble() ?? 0.0,
              studentsEnrolled:
              (courseMain['enrolledStudents'] as num?)?.toDouble() ?? 0.0,
              description: courseMain['description'] ?? '',
              lectures: courseMain['lectures']?.toString() ?? '',
              learningTime: courseMain['duration'] ?? '',
              typeCertification: courseMain['certification'] ?? '',
              skills: (courseMain['skills'] as List?)?.map((s) => s.toString()).toList() ?? [],
            ),
          );
        }).toList();

        items.add(SuggestionsCarouselItem(productList: relatedItems));
      }

      // ----- Top Courses -----
      final topRaw = feedData['topCourses'] as List<dynamic>?;
      if (topRaw != null && courseMain != null) {
        final topItems = topRaw.map((e) {
          return ProductListItem(
            product: Product(
              nameProduct: e['title'] ?? 'Unknown',
              authorProduct: e['institute'] ?? '',
              ratingProduct: (e['rating'] as num?)?.toDouble() ?? 0.0,
              imageURL: e['image'] ?? '',
              priceProduct: (courseMain['price'] as num?)?.toDouble() ?? 0.0,
              studentsEnrolled:
              (courseMain['enrolledStudents'] as num?)?.toDouble() ?? 0.0,
              description: courseMain['description'] ?? '',
              lectures: courseMain['lectures']?.toString() ?? '',
              learningTime: courseMain['duration'] ?? '',
              typeCertification: courseMain['certification'] ?? '',
              skills: (courseMain['skills'] as List?)?.map((s) => s.toString()).toList() ?? [],
            ),
          );
        }).toList();
        items.add(TopCoursesCarouselItem(productList: topItems));
      }

      // ----- Main Course -----
      if (courseMain != null) {
        final product = Product(
          nameProduct: courseMain['title'] ?? 'Unknown',
          authorProduct: courseMain['institute'] ?? '',
          ratingProduct: (courseMain['rating'] as num?)?.toDouble() ?? 0.0,
          imageURL: courseMain['thumbnail'] ?? '',
          priceProduct: (courseMain['price'] as num?)?.toDouble() ?? 0.0,
          studentsEnrolled:
          (courseMain['enrolledStudents'] as num?)?.toDouble() ?? 0.0,
          description: courseMain['description'] ?? '',
          lectures: courseMain['lectures']?.toString() ?? '',
          learningTime: courseMain['duration'] ?? '',
          typeCertification: courseMain['certification'] ?? '',
          skills: (courseMain['skills'] as List?)?.map((s) => s.toString()).toList() ?? [],
        );
        items.add(ProductListItem(product: product));
      }

      if (kDebugMode) {
        print('[MainController] loadData finished. items length = ${items.length}');
      }
    } catch (e, st) {
      if (kDebugMode) print('[MainController] Fatal error in loadData: $e\n$st');
    }
  }
}
