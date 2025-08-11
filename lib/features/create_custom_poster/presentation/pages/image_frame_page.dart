import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:unique/core/themes/app_colors.dart';
import 'package:unique/features/create_custom_poster/presentation/controllers/create_poster_controller.dart';

class ImageFramePage extends StatelessWidget {
  const ImageFramePage({super.key});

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
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14.5),
                    child: Image.file(
                      controller.imageFile!,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 16.0),
                  Text(
                    '12x16" with No Frame',
                    style: TextStyle(color: Color(0xFF717182), fontSize: 12.25),
                  ),
                ],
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
                    'Select Frame',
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
                        return GestureDetector(
                          onTap: () => controller.toggleFrame(index),
                          child: GetBuilder<CreatePosterController>(
                            builder: (controller) => Container(
                              margin: EdgeInsets.only(bottom: 10.5),
                              width: double.infinity,
                              padding: EdgeInsets.all(14.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14.5),
                                color: controller.selectedFrameIndex == index
                                    ? AppColors.primaryColor.withAlpha(10)
                                    : null,
                                border: Border.all(
                                  color: controller.selectedFrameIndex == index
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
                                            controller.selectedFrameIndex ==
                                                index
                                            ? AppColors.primaryColor
                                            : Color(0xFF717182),
                                        width:
                                            controller.selectedFrameIndex ==
                                                index
                                            ? 4
                                            : 1,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.5),
                                  Container(
                                    height: 35.0,
                                    width: 35.0,
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(3.5),
                                    ),
                                  ),
                                  SizedBox(width: 10.5),
                                  Text(
                                    'Black Wood Frame',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.0,
                                      color: Colors.black,
                                    ),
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
                onPressed: () {},
                child: Text(
                  'Continue to Review',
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
