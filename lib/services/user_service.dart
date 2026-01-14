import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:keang1/configs/config_app.dart';
import 'package:shared_preferences/shared_preferences.dart';




class UserService {
  Future<String> login(String username, String password) async {
    var url = Uri.https(ConfigApp.baseUrl, ConfigApp.login);
    var payload = {
      "username": username,
      "password": password,
    };

    var response = await http.post(url, body: payload);

    if (response.statusCode == 201) {
      var data = jsonDecode(response.body);
      saveData(data["token"]);
      print("Token: ${data["token"]}}");
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', "${data["token"]}");
      // print("Success");
      return "success";
    } else {
      // print("Failed");
      return "failed";
    }
  }
}
saveData(String token) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString('token', token);
}



