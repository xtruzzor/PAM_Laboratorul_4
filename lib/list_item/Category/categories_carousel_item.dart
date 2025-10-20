import 'package:lab2/list_item/Category/category_list_item.dart';
import 'package:lab2/list_item/list_item.dart';

class CategoriesCarouselItem extends ListItem{
  final List<CategoryListItem> categoriesList;

  CategoriesCarouselItem({required this.categoriesList});
}