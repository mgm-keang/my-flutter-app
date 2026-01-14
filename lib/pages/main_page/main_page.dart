import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:keang1/models/product_model.dart';
import 'package:keang1/pages/HomePage.dart';
import 'package:keang1/pages/cart_page/cart_page.dart';
import 'package:keang1/pages/category_page/category_page.dart';
import 'package:keang1/pages/favorite_page/fovarite_page.dart';
import 'package:keang1/pages/login_page/login_page.dart';
import 'package:keang1/pages/profile_page/profile_page.dart';
import 'package:keang1/services/user_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainPage extends StatefulWidget{
  String routeName = '/main';
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  int page_index = 0;
  var listPage =[
    HomePage(),
    CategoryPage(),
    CartPage(),
    FavoritePage(),
    ProfilePage(),
    ProfilePage(),
  ];

  _getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    print("Your token: ${token}");

    if(token==null){
      Navigator.pushNamed(context, LoginPage().routeName);
    }
  }
  _removeToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    var data = prefs.getString('product');


    Welcome p = Welcome.fromJson(jsonDecode(data!));
    print("Data : ${jsonEncode(p)}");
    await prefs.remove('token');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: page_index==0? AppBar(
        backgroundColor: Colors.yellowAccent,
        title: Text("Megamind"),
        centerTitle: true,
        actions: [
          
          InkWell(
              onTap: (){
                _removeToken();
              },
              child: Icon(Icons.search_outlined)),

          SizedBox(width: 10,),
          InkWell(
            onTap: (){
              _getToken();
            },
              child: Icon(Icons.notifications_outlined)), SizedBox(width: 10)],
      ):null,
      body: listPage[page_index],
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: Colors.black45,
          selectedItemColor: Colors.red,
          showUnselectedLabels: true,
          currentIndex: page_index,
          onTap: (index){
            page_index=index;

            setState(() {

            });
          },
          items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label:"Home"),
        BottomNavigationBarItem(icon: Icon(Icons.category_outlined), label:"Category"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label:"Shopping"),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border_outlined), label:"Favorite"),
        BottomNavigationBarItem(icon: Icon(Icons.person_3_outlined), label:"Profile"),
      ]),
    );
  }
}