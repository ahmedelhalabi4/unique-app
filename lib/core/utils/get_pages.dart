import 'package:get/get.dart';
import 'package:unique/core/constants/app_route.dart';
import 'package:unique/features/create_custom_poster/presentation/pages/create_custom_poster_page.dart';

List<GetPage<dynamic>>? getPages = [
  GetPage(
    name: AppRoute.createCustomPoster,
    page: () => CreateCustomPosterPage(),
  ),
];
