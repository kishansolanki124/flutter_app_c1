import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'core/config/env_config.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/storage_service.dart';
import 'data/services/auth_service.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set environment here — change to .uat or .production for other builds
  EnvConfig.setEnvironment(Environment.development);

  await GetStorage.init();

  // Register core services
  await Get.putAsync<StorageService>(() async => StorageService().init());
  await Get.putAsync<AuthService>(() async => AuthService().init());

  runApp(const EVChargingApp());
}

class EVChargingApp extends StatelessWidget {
  const EVChargingApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = Get.find<StorageService>().isLoggedIn;

    return GetMaterialApp(
      title: EnvConfig.appName,
      debugShowCheckedModeBanner: EnvConfig.isDebugMode,
      theme: AppTheme.lightTheme,
      initialRoute: isLoggedIn ? AppRoutes.home : AppRoutes.login,
      getPages: AppPages.routes,
      defaultTransition: Transition.cupertino,
    );
  }
}
