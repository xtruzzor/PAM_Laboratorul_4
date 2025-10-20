import 'package:flutter/cupertino.dart';
import 'package:lab2/list_item/ContinueWatching/continueWatching_carousel_list_item.dart';
import 'package:lab2/resources/strings.dart';
import 'package:lab2/resources/app_icons.dart';

import 'continueWatchingProduct_widget.dart';


class CarouselContinueWatchingWidget extends StatelessWidget {
  const CarouselContinueWatchingWidget({super.key, required this.item});

  final ContinueWatchingCarouselListItem item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Textul adăugat
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                Strings.continueWatching,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.05,
                  color: Color(0XFF00434c),
                ),
              ),


            ],
          ),
        ),


        Column(
          children: List.generate(
            item.viewedList.length,
                (index) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ContinueWatchingProductWidget(item: item.viewedList[index]),
            ),
          ),
        ),

      ],
    );
  }
}





