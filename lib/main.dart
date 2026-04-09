import 'package:flutter/material.dart';
import 'core/routing/app_router.dart';
import 'core/di/service_locator.dart';
import 'lumi_orders_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(LumiOrdersApp(appRouter: AppRouter()));
}
