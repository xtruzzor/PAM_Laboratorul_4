import 'package:flutter/cupertino.dart';
import 'package:lab2/list_item/welcome_bar_list_item.dart';
import 'package:lab2/model/user.dart';
import 'package:lab2/resources/strings.dart';
import 'package:lab2/resources/app_icons.dart';


class WelcomeBarWidget extends StatelessWidget {
  const WelcomeBarWidget({super.key, required this.item}); 
  
  final WelcomeBarListItem item;

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:  EdgeInsets.only(bottom: 16, top: 20),

      child: Row(

        children: [

          Text(Strings.welcome, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 25, letterSpacing: 0.05, color: Color(0xFF000000), fontFamily: 'Plus Jakarta Sans'),),
          const SizedBox(width: 8),
          Text(item.user.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 25, letterSpacing: 0.05, color: Color(0xFF00434C),fontFamily: 'Plus Jakarta Sans'),),


          Expanded(child: Container()),
          AppIcons.notificationIcon,
        ],

      ),
    );
  }
}





