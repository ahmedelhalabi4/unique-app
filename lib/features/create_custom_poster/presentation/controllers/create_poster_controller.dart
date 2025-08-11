import 'dart:developer';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CreatePosterController extends GetxController {
  File? imageFile;
  bool loading = false;

  late PageController pageController;

  List<String> steps = ['Upload', 'Size', 'Frame', 'Review'];

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  int currentIndex = 0;
  int selectedSizedIndex = 0;
  int selectedFrameIndex = 0;

  void toggleCurrentPage(int index) {
    currentIndex = index;
    update();
  }

  void toggleSize(int index) {
    selectedSizedIndex = index;
    update();
  }

  void toggleFrame(int index) {
    selectedFrameIndex = index;
    update();
  }

  void pickImage() async {
    try {
      loading = true;
      update();
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      loading = false;
      update();
      if (image != null) {
        imageFile = File(image.path);
      }
    } catch (e) {
      log(e.toString());
      loading = false;
      update();
    }
  }
}
