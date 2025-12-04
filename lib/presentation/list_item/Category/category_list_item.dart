
import '../../../domain/entities/category.dart' as model;
import '../list_item.dart';

class CategoryListItem extends ListItem {
  final model.Category category;

  CategoryListItem({required this.category});
}
