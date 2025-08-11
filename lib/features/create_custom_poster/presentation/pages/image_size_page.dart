import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:unique/core/themes/app_colors.dart';
import 'package:unique/features/create_custom_poster/presentation/controllers/create_poster_controller.dart';

class ImageSizePage extends StatelessWidget {
  const ImageSizePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreatePosterController>();

    return Padding(
      padding: const EdgeInsets.all(21.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(14.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.5),
                border: Border.all(color: Colors.black.withAlpha(26)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14.5),
                child: Image.file(
                  controller.imageFile!,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              height: 21,
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.5),
                border: Border.all(color: Colors.black.withAlpha(26)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Size',
                    style: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 14.0),
                  SizedBox(
                    height: 300.0,
                    child: ListView.builder(
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return GetBuilder<CreatePosterController>(
                          builder: (controller) => GestureDetector(
                            onTap: () => controller.toggleSize(index),
                            child: Container(
                              margin: EdgeInsets.only(bottom: 10.5),
                              width: double.infinity,
                              padding: EdgeInsets.all(14.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14.5),
                                color: controller.selectedSizedIndex == index
                                    ? AppColors.primaryColor.withAlpha(10)
                                    : null,
                                border: Border.all(
                                  color: controller.selectedSizedIndex == index
                                      ? AppColors.primaryColor
                                      : Colors.black.withAlpha(26),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    height: 14.0,
                                    width: 14.0,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color:
                                            controller.selectedSizedIndex ==
                                                index
                                            ? AppColors.primaryColor
                                            : Color(0xFF717182),
                                        width:
                                            controller.selectedSizedIndex ==
                                                index
                                            ? 4
                                            : 1,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.5),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '8x10"',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14.0,
                                          color: Colors.black,
                                        ),
                                      ),
                                      Text(
                                        'Perfect for desk displays',
                                        style: TextStyle(
                                          fontSize: 12.25,
                                          color: Color(0xFF717182),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Text(
                                    '\$25',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.0,
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 21.0),
            Container(
              padding: EdgeInsets.all(14.0),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withAlpha(10),
                borderRadius: BorderRadius.circular(10.5),
                border: Border.all(
                  color: AppColors.primaryColor.withAlpha(50),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppColors.primaryColor,
                    size: 17.5,
                  ),
                  SizedBox(width: 10.5),
                  Text(
                    'All posters printed at 300 DPI for crisp quality',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 12.25,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 21.0),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.5),
                  ),
                  elevation: 0.0,
                ),
                onPressed: () => controller.pageController.nextPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                ),
                child: Text(
                  'Continue to Frame Selection',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 12.25,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
