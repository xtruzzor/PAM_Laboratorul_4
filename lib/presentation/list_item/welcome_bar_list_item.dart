

import '../../domain/entities/user.dart';
import 'list_item.dart';


class WelcomeBarListItem extends ListItem{
    final User user;

    WelcomeBarListItem({required this.user});
}