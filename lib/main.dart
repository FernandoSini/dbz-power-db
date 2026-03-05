import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:dbz_power_database/src/features/home/presentation/navigation/pages/base_page.dart';
import 'package:dbz_power_database/src/features/home/presentation/navigation/pages/home_page.dart';
import 'package:dbz_power_database/src/features/home/presentation/navigation/pages/planets_page.dart';
import 'package:dbz_power_database/src/features/home/presentation/navigation/pages/transformations_page.dart';
import 'package:dbz_power_database/src/features/splash/presentation/pages/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}

Future<void> main() async {
  await runZonedGuarded<Future<void>>(
    () async {
     /*  HttpClient().badCertificateCallback =
          ((X509Certificate cert, String host, int port) => true); */
            HttpOverrides.global = new MyHttpOverrides();

      WidgetsFlutterBinding.ensureInitialized();
      FlutterSecureStorage();
      runApp(
        ProviderScope(
          overrides: [],
          child: MyApp(key: ValueKey("MyApp")),
        ),
      );
    },
    (error, stackTrace) {
      log("error: ", error: error, stackTrace: stackTrace);
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(splashFactory: NoSplash.splashFactory),
      routes: {
        "/splash": (context) => const SplashPage(),
        "/": (context) => const BasePage(),
        "/home": (context) => const HomePage(),
        "/planets": (context) => const PlanetsPage(),
        "/transformations": (context) => const TransformationsPage(),
      },
      initialRoute: "/splash",
    );
  }
}
