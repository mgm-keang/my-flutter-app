import 'package:keang1/pages/detailPage/detail_page.dart';
import 'package:keang1/pages/login_page/login_page.dart';
import 'package:keang1/pages/main_page/main_page.dart';
import 'package:keang1/pages/splash_page/splash_page.dart';

var appRoute = {
  SplashPage().routeName : (context)=> SplashPage(),
  MainPage().routeName : (context)=> MainPage(),
  LoginPage().routeName : (context)=> LoginPage(),
  DetailPage.routeName : (context)=> DetailPage(),

};