import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/themes/app_colors.dart';
import '../controllers/create_poster_controller.dart';

class StepWidget extends StatelessWidget {
  const StepWidget({
    super.key,
    required this.index,
  });

  final int index;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GetBuilder<CreatePosterController>(
        init: CreatePosterController(),
        builder: (controller) => Row(
          children: [
            CircleAvatar(
              backgroundColor: controller.currentIndex > index
                  ? Colors.green
                  : controller.currentIndex == index
                  ? AppColors.primaryColor
                  : Color(0xFFececf0),
              radius: 14.0,
              child: controller.currentIndex > index
                  ? Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 14.0,
                    )
                  : Text(
                      '${index + 1}',
                      style: TextStyle(
                        fontSize: 12.25,
                        color: controller.currentIndex > index
                            ? Colors.white
                            : controller.currentIndex == index
                            ? Colors.white
                            : Color(0xFF717182),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
            ),
            SizedBox(width: 4),
            AnimatedContainer(
              height: 1.75,
              width:
                  (MediaQuery.of(context).size.width - 64 - 14 * 4 - 8 * 3) / 4,
              duration: Duration(milliseconds: 300),
              decoration: BoxDecoration(
                color: controller.currentIndex > index
                    ? Colors.green
                    : controller.currentIndex == index
                    ? AppColors.primaryColor
                    : Color(0xFFececf0),
              ),
            ),
            SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}
