import 'package:fetch_daily/data/repositories/breed_repository.dart';
import 'package:fetch_daily/data/repositories/pet_repository.dart';
import 'package:fetch_daily/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final box = await Hive.openBox<String>('fetch_daily_box');

  Get.put(PetRepository(box), permanent: true);
  Get.put(BreedRepository(), permanent: true);

  final hasPet = Get.find<PetRepository>().hasPet;
  final initialRoute = hasPet ? AppRoutes.today : AppRoutes.onboarding;

  runApp(FetchDailyApp(initialRoute: initialRoute));
}
