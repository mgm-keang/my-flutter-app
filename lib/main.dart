import 'package:flutter/material.dart';
import 'package:keang1/pages/HomePage.dart';
import 'package:keang1/pages/main_page/main_page.dart';
import 'package:keang1/pages/splash_page/splash_page.dart';
import 'package:keang1/routes/routes.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        // debugShowCheckedModeBanner: false,
        // home: SplashPage(),
      initialRoute: SplashPage().routeName,
      routes: appRoute,
    );
  }
}
