import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kotoba_app/router/app_router.dart';

import 'core/database/database_seeder.dart';
import 'core/database/hive_init.dart';

Future<void> _initializeApp() async {
  // Initialize any necessary services or configurations here

  await EasyLocalization.ensureInitialized();
  await HiveInit.init();
  await DatabaseSeeder.seed();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await _initializeApp();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('vi')],
      path: 'assets/translations',
      fallbackLocale: const Locale('vi'),
      startLocale: const Locale('vi'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Kotoba App',
      debugShowCheckedModeBanner: false,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF31CA02)),
        useMaterial3: true,
      ),
      routerConfig: appRouter,
    );
  }
}
