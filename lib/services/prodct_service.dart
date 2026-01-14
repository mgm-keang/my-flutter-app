import 'package:http/http.dart' as http;
import 'package:keang1/models/product_model.dart';
import '../configs/config_app.dart';

class ProductService {
  Future<List<Welcome>> getAllProducts() async {
    var url = Uri.https(ConfigApp.baseUrl, ConfigApp.product);

    print("Fetching URL: $url"); // Print the URL to check it

    try {
      var response = await http.get(url);

      if (response.statusCode == 200) {
        List<Welcome> products = welcomeFromJson(response.body);
        return products;
      } else {
        // Print the specific error code
        print("API Error: Status Code ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Network Error: $e");
      return [];
    }
  }
}