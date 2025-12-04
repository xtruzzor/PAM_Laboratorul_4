

import 'package:flutter/cupertino.dart';
import 'package:lab2/presentation/widgets/product_widget.dart';

import '../list_item/suggestions_carousel_item.dart';
import '../resources/strings.dart';

class CarouselSuggestionsProductWidget extends StatelessWidget {
  const CarouselSuggestionsProductWidget({super.key, required this.item});

  final SuggestionsCarouselItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0x0fffffff),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Padding(
            padding: const EdgeInsets.fromLTRB(0, 4, 0, 2),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  Strings.suggestions,
                  style: const TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.05,
                    color: Color(0XFF00434c),
                  ),
                ),
                Text(
                  'See all',
                  style: const TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w400,
                    fontSize: 10,
                    letterSpacing: 0.02,
                    decoration: TextDecoration.underline,
                    color: Color(0xFF6C6C6C),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 157,


            child: Container(
              color: Color(0x00ffffff),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: item.productList.length,
                itemBuilder: (context, index) {
                  return ProductWidget(item: item.productList[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
