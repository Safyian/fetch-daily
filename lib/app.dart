import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fetch_daily/core/theme/theme.dart';
import 'package:fetch_daily/routes/app_pages.dart';

class FetchDailyApp extends StatelessWidget {
  final String initialRoute;

  const FetchDailyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Fetch Daily',
      theme: FetchTheme.light,
      getPages: AppPages.pages,
      initialRoute: initialRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
