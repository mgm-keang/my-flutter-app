import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:keang1/pages/main_page/main_page.dart';
import 'package:keang1/services/user_service.dart';

class LoginPage extends StatefulWidget{
  String routeName = '/login';
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final _userService = UserService();
  final _userNameController =TextEditingController();
  final _passwordController = TextEditingController();
  login() async {
    String username = _userNameController.text;
    String password = _passwordController.text;
    print("Data : ${username} ${password}");
    var result = await _userService.login(username, password);
    if (result == "success"){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text("Login Login Successfull")),

      );
      Navigator.pushReplacementNamed(context, MainPage().routeName);
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("Login Fieled"),
          )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 120),
              Container(

                  alignment: Alignment.center,
                  child: Text("Login", style: TextStyle(fontSize: 45),)
              ),
              SizedBox(height: 60),
              TextField(
                controller: _userNameController,
                style: TextStyle(fontSize: 20),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.person, size: 20,),
                  ),
                  hintText: "Username",
                ),
              ),
              SizedBox(height: 20,),
              TextField(
                obscureText: true,
                controller: _passwordController,
                style: TextStyle(fontSize: 20),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.password, size: 20,),
                  ),
                  hintText: "Password",
                ),
              ),
              SizedBox(height: 20,),
              Container(
                alignment: Alignment.center,
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.red,
                ),

                child: InkWell(
                    onTap: () {
                      login();
                    },
                    child: Text("Login", style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),)),
              ),
            ],
          )),
    );
  }
}