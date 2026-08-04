import 'package:get/get.dart';
import '../controllers/home_binding.dart';
import '../pages/home/home_view.dart';

class AppPages {
  // ignore: constant_identifier_names
  static const INITIAL = '/';

  static final pages = [
    GetPage(
      name: '/',
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
  ];
}
