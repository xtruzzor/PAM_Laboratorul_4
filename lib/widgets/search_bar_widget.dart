import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab2/list_item/search_bar_list_item.dart';
import '../resources/app_icons.dart';
import '../resources/strings.dart';

class SearchBarWidget extends StatelessWidget{
  const SearchBarWidget({super.key, required this.item});

  final SearchBarListItem item;

  @override
  Widget build(BuildContext context) {

    return Container(

      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xFFD9D9D9), width: 1),
        borderRadius: BorderRadius.circular(100),
      ),

      height: 30,
      width: 300,


      padding: EdgeInsets.symmetric(horizontal: 16),

      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(),
              child: Text(Strings.search, style: const TextStyle(fontFamily: 'Plus Jakarta Sans', fontWeight: FontWeight.w400, fontSize: 12, letterSpacing: 0.02, color: Color(0xFF898888))),
            ),
          ),
          AppIcons.searchIcon,
        ],
      ),

    );

  }}