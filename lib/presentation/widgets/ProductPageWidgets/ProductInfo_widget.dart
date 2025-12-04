import 'package:flutter/material.dart';
import 'package:get/get.dart';



import '../../controller/ProductController.dart';
import '../../resources/app_icons.dart'; // sau Icons dacă nu folosești lucide

class CourseInfoWidget extends StatelessWidget {
  const CourseInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.find<ProductController>();

    const textStyleTitle = TextStyle(
      fontFamily: "Plus Jakarta Sans",
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: Color(0xFF00707E),
    );
    const textStyleValue = TextStyle(
      fontFamily: "Plus Jakarta Sans",
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: Color(0xFF6C6C6C),
    );

    // 🔧 Modificare: acum acceptă Widget, nu IconData
    Widget infoRow(Widget icon, String title, String value) {
      return Padding(
        padding: const EdgeInsets.only(top: 10, left: 30, right: 30),

        child: Row(
          children: [
            icon,
            const SizedBox(width: 10),
            Expanded(
              child: Text(title, style: textStyleTitle),
            ),
            Text(value, style: textStyleValue),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        infoRow(AppIcons.bookIcon, "Lectures", "${controller.product.lectures.toString()}+ Lectures"),
        infoRow(AppIcons.clockIcon, "Learning Time", "${controller.product.learningTime.toString()} Weeks"),
        infoRow(AppIcons.awardIcon, "Certification", controller.product.typeCertification),
      ],
    );
  }
}
