

import 'package:lab2/list_item/list_item.dart';
import 'package:lab2/list_item/product_list_item.dart';

class TopCoursesCarouselItem extends ListItem {
  final List<ProductListItem> productList;

  TopCoursesCarouselItem({required this.productList});
}