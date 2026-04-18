import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'core/config/env_config.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_service.dart';
import 'core/utils/storage_service.dart';
import 'data/services/auth_service.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  EnvConfig.setEnvironment(Environment.development);

  await GetStorage.init();

  await Get.putAsync<StorageService>(() async => StorageService().init());
  await Get.putAsync<ThemeService>(() async => ThemeService().init());
  await Get.putAsync<AuthService>(() async => AuthService().init());

  runApp(const EVChargingApp());
}

class EVChargingApp extends StatelessWidget {
  const EVChargingApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = Get.find<StorageService>().isLoggedIn;
    final themeService = Get.find<ThemeService>();

    // ✅ No Obx wrapper — GetMaterialApp handles theme internally
    return GetMaterialApp(
      title: EnvConfig.appName,
      debugShowCheckedModeBanner: EnvConfig.isDebugMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeService.themeMode.value,
      // initial value only
      initialRoute: isLoggedIn ? AppRoutes.home : AppRoutes.login,
      getPages: AppPages.routes,
      defaultTransition: Transition.cupertino,
    );
  }
}
