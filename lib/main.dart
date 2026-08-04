import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pages/app_pages.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    GetMaterialApp(
      title: 'Ashraful Alam — Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.pages,
    ),
  );
}
