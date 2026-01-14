import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:keang1/pages/main_page/main_page.dart';

class SplashPage extends StatefulWidget{
  String routeName = '/splash';
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
  }
  @override
  void didChangeDependencies() {
    _delayToMain();
    super.didChangeDependencies();
  }
  _delayToMain(){
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, MainPage().routeName);
    });
  }

  @override
  Widget build(Object context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(

        child: Image.network(
          width: 300,
          height: 300,
            fit: BoxFit.contain,
          "https://imgs.search.brave.com/KjgLDzsE5u52pO3DOM6N2G1p6ABMWFOnzDQM_qq55II/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlenku/Y29tL3N5c3RlbS9y/ZXNvdXJjZXMvdGh1/bWJuYWlscy8wMTEv/NjUzLzY1My9zbWFs/bC9lY28tZnJpZW5k/bHktc21hcnQtY2l0/eS1sb2dvLWRlc2ln/bi1ibHVlLWZ1bGxj/b2xvci1wbmcucG5n"
        ),

      ),
    );
  }
}
