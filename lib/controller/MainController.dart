import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lab2/list_item/Category/category_list_item.dart';
import 'package:lab2/list_item/ContinueWatching/continueWatchingProduct_list_item.dart';
import 'package:lab2/list_item/ContinueWatching/continueWatching_carousel_list_item.dart';
import 'package:lab2/list_item/list_item.dart';
import 'package:lab2/list_item/product_list_item.dart';
import 'package:lab2/list_item/search_bar_list_item.dart';
import 'package:lab2/list_item/topCourses_carousel_item.dart';
import 'package:lab2/model/product.dart';
import 'package:lab2/model/user.dart';
import 'package:lab2/model/viewedProduct.dart';
import '../list_item/Category/categories_carousel_item.dart';
import '../list_item/suggestions_carousel_item.dart';
import '../list_item/welcome_bar_list_item.dart';
import '../model/category.dart' as model;


class MainController extends GetxController {
  RxList<ListItem> items = RxList();

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {

      final String viewedProductRaw = await rootBundle.loadString('resources/data/viewedProduct.json');
      final viewedProductData = json.decode(viewedProductRaw);

      final String categoryRaw = await rootBundle.loadString('resources/data/category.json');
      final categoryData = json.decode(categoryRaw);

      final String productSuggestionsRaw = await rootBundle.loadString('resources/data/productSuggestions.json');
      final productSuggestionsData = json.decode(productSuggestionsRaw);

      final String productTopRaw = await rootBundle.loadString('resources/data/productTop.json');
      final productTopData = json.decode(productTopRaw);

      final String user = await rootBundle.loadString('resources/data/userData.json');
      final userData = json.decode(user);


      items.clear();

      try {
        final List<dynamic>? userRaw = (userData['userData'] is List) ? List<dynamic>.from(userData['userData']) : null;
        if (userRaw != null) {
          final e = userRaw.first;
          final userName = e['userName'] ?? 'Unknown';
          items.add(WelcomeBarListItem(user: User(name: userName)));
        }
      } catch (e, st) {
        if (kDebugMode) {
          print('[MainController] Error parsing continueWatching: $e\n$st');
        }
      }

      items.add(SearchBarListItem());

      try {
        final List<dynamic>? viewedListRaw = (viewedProductData['continueWatching'] is List) ? List<dynamic>.from(viewedProductData['continueWatching']) : null;
        if (viewedListRaw != null) {
          final viewedList = viewedListRaw.map((e) {
            final name = e['nameProduct'] ?? 'Unknown';
            final author = e['authorProduct'] ?? '';
            final image = e['imageURL'] ?? '';
            final progress = (e['progressProduct'] is num) ? (e['progressProduct'] as num).toDouble() : 0.0;
            final rating = (e['ratingProduct'] is num) ? (e['ratingProduct'] as num).toDouble() : 0.0;
            return ContinueWatchingProductListItem(
              viewedproduct: ViewedProduct(
                nameProduct: name,
                authorProduct: author,
                imageURL: image,
                progressProduct: progress,
                ratingProduct: rating,
              ),
            );
          }).toList();
          items.add(ContinueWatchingCarouselListItem(viewedList: viewedList));
        } else {
          if (kDebugMode) {
            print('[MainController] No continueWatching list found or it is invalid.');
          }
        }
      } catch (e, st) {
        if (kDebugMode) {
          print('[MainController] Error parsing continueWatching: $e\n$st');
        }
      }


      try {
        final List<dynamic>? categoriesRaw = (categoryData['categories'] is List) ? List<dynamic>.from(categoryData['categories']) : null;
        if (categoriesRaw != null) {
          final catItems = categoriesRaw.map((e) {
            final name = e['nameCategory'] ?? 'Unknown';
            return CategoryListItem(category: model.Category(nameCategory: name));
          }).toList();
          items.add(CategoriesCarouselItem(categoriesList: catItems));
        } else {
          if (kDebugMode) {
            print('[MainController] No categories list found or it is invalid.');
          }
        }
      } catch (e, st) {
        if (kDebugMode) {
          print('[MainController] Error parsing categories: $e\n$st');
        }
      }

      try {
        final List<dynamic>? suggestionsRaw = (productSuggestionsData['suggestions'] is List) ? List<dynamic>.from(productSuggestionsData['suggestions']) : null;
        if (suggestionsRaw != null) {
          final suggestionItems = suggestionsRaw.map((e) {
            final name = e['nameProduct'] ?? 'Unknown';
            final author = e['authorProduct'] ?? '';
            final rating = (e['ratingProduct'] is num) ? (e['ratingProduct'] as num).toDouble() : 0.0;
            final image = e['imageURL'] ?? '';
            final price = (e['priceProduct'] is num) ? (e['priceProduct'] as num).toDouble() : 0.0;
            final students = (e['studentsEnrolled'] is num) ? (e['studentsEnrolled'] as num).toDouble() : 0.0;
            final description = e['description'] ?? '';
            final lectures = (e['lectures'] is num) ? (e['lectures'] as num).toDouble() : 0.0;
            final learningTime = (e['learningTime'] is num) ? (e['learningTime'] as num).toDouble() : 0.0;
            final typeCert = e['typeCertification'] ?? '';
            final skills = (e['skills'] is List) ? List<String>.from(e['skills'].map((s) => s.toString())) : <String>[];
            return ProductListItem(
              product: Product(
                nameProduct: name,
                authorProduct: author,
                ratingProduct: rating,
                imageURL: image,
                priceProduct: price,
                studentsEnrolled: students,
                description: description,
                lectures: lectures,
                learningTime: learningTime,
                typeCertification: typeCert,
                skills: skills,
              ),
            );
          }).toList();
          items.add(SuggestionsCarouselItem(productList: suggestionItems));
        } else {
          if (kDebugMode) {
            print('[MainController] No suggestions list found or it is invalid.');
          }
        }
      } catch (e, st) {
        if (kDebugMode) {
          print('[MainController] Error parsing suggestions: $e\n$st');
        }
      }

      // Top Courses (defensive parsing)
      try {
        final List<dynamic>? topRaw = (productTopData['topCourses'] is List) ? List<dynamic>.from(productTopData['topCourses']) : null;
        if (topRaw != null) {
          final topItems = topRaw.map((e) {
            final name = e['nameProduct'] ?? 'Unknown';
            final author = e['authorProduct'] ?? '';
            final rating = (e['ratingProduct'] is num) ? (e['ratingProduct'] as num).toDouble() : 0.0;
            final image = e['imageURL'] ?? '';
            final price = (e['priceProduct'] is num) ? (e['priceProduct'] as num).toDouble() : 0.0;
            final students = (e['studentsEnrolled'] is num) ? (e['studentsEnrolled'] as num).toDouble() : 0.0;
            final description = e['description'] ?? '';
            final lectures = (e['lectures'] is num) ? (e['lectures'] as num).toDouble() : 0.0;
            final learningTime = (e['learningTime'] is num) ? (e['learningTime'] as num).toDouble() : 0.0;
            final typeCert = e['typeCertification'] ?? '';
            final skills = (e['skills'] is List) ? List<String>.from(e['skills'].map((s) => s.toString())) : <String>[];
            return ProductListItem(
              product: Product(
                nameProduct: name,
                authorProduct: author,
                ratingProduct: rating,
                imageURL: image,
                priceProduct: price,
                studentsEnrolled: students,
                description: description,
                lectures: lectures,
                learningTime: learningTime,
                typeCertification: typeCert,
                skills: skills,
              ),
            );
          }).toList();
          items.add(TopCoursesCarouselItem(productList: topItems));
        } else {
          if (kDebugMode) {
            print('[MainController] No topCourses list found or it is invalid.');
          }
        }
      } catch (e, st) {
        if (kDebugMode) {
          print('[MainController] Error parsing topCourses: $e\n$st');
        }
      }

      if (kDebugMode) {
        print('[MainController] loadData finished. items length = ${items.length}');
      }

    } catch (e, st) {
      if (kDebugMode) {
        print('[MainController] Fatal error in loadData: $e\n$st');
      }
    }
  }

}