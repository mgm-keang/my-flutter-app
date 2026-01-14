import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DetailPage extends StatefulWidget {
  // Define route name static for easy access
  static const String routeName = '/DetailPage';

  const DetailPage({Key? key}) : super(key: key);

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  Map<String, dynamic> data = {};
  bool status = false;


  _saveProduct()async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('product', jsonEncode(data));
  }

  @override
  void didChangeDependencies() {
    _saveProduct();
    super.didChangeDependencies();
    // Safely retrieve arguments passed from HomePage
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is Map<String, dynamic>) {
      setState(() {
        data = args;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. Safety Check: If data hasn't loaded yet
    if (data.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text("Loading..."), elevation: 0),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,

      // --- APP BAR ---
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Detail",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_outlined, color: Colors.black),
                onPressed: () {},
              ),
              Positioned(
                right: 5,
                top: 5,
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    "2",
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              )
            ],
          ),
          SizedBox(width: 10),
        ],
      ),

      // --- BODY ---
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 2. Header Image
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: Color(0xFFFDC95D), // Yellow background
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Image.network(
                  data['image'] ?? '',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.broken_image, size: 100, color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 20),

            // 3. Main Content Area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Heart Icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 4,
                        child: Text(
                          data['title'] ?? 'Unknown', // Matches HomePage key
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: InkWell(
                            onTap: () {
                              setState(() {
                                status = !status;
                              });
                            },
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: status
                                  ? Icon(Icons.favorite, color: Colors.red, size: 28)
                                  : Icon(Icons.favorite_border, size: 28),
                            )),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  // Rating Stars
                  Row(
                    children: [
                      ...List.generate(4, (index) => Icon(Icons.star, color: Colors.amber, size: 20)),
                      Icon(Icons.star_half, color: Colors.amber, size: 20),
                      SizedBox(width: 5),
                      Text(
                        "(4.6)",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  // Price and Buttons
                  Row(
                    children: [
                      Text(
                        "\$${data['price']}", // Interpolate price (handles int/double)
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      Spacer(),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.green),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text("Add To Cart",
                            style: TextStyle(color: Colors.green)),
                      ),
                      SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text("Buy Now",
                            style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                  SizedBox(height: 25),

                  // Description
                  Text(
                    "Description",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    data['description'] ?? "No description available.",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 25),

                  // --- RELATED PRODUCTS SECTION ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Related Products",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text("See All", style: TextStyle(color: Colors.black)),
                    ],
                  ),
                  SizedBox(height: 15),

                  // Horizontal List of Related Products
                  Container(
                    height: 240,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      // Check if relatedProducts exists, defaults to 0
                      itemCount: (data['relatedProducts'] as List?)?.length ?? 0,
                      itemBuilder: (context, index) {
                        final List related = data['relatedProducts'];
                        final product = related[index];

                        // Skip the current product so it doesn't recommend itself
                        if (product['title'] == data['title']) {
                          return SizedBox.shrink();
                        }

                        return _buildRelatedProductCard(
                            context,
                            product['title'],
                            product['price'],
                            product['image'],
                            product['description']
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widget for Related Product Card
  Widget _buildRelatedProductCard(
      BuildContext context, String title, var price, String imageUrl, String? desc) {
    return GestureDetector(
      onTap: () {
        // Navigate recursively to DetailPage
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(),
            settings: RouteSettings(
              arguments: {
                // Pass new product details
                'title': title,
                'price': price,
                'image': imageUrl,
                'description': desc,
                // Pass the SAME list of related products forward
                'relatedProducts': data['relatedProducts'],
              },
            ),
          ),
        );
      },
      child: Container(
        width: 160,
        margin: EdgeInsets.only(right: 15, bottom: 5),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 5,
                spreadRadius: 1,
              )
            ]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              child: Stack(
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(Icons.broken_image, size: 50, color: Colors.grey),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Icon(Icons.favorite_border, size: 20, color: Colors.grey),
                  ),
                ],
              ),
            ),
            // Details
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, size: 14, color: Colors.amber),
                      Icon(Icons.star, size: 14, color: Colors.amber),
                      Icon(Icons.star, size: 14, color: Colors.amber),
                      Icon(Icons.star, size: 14, color: Colors.amber),
                    ],
                  ),
                  SizedBox(height: 5),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$$price",
                        style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold),
                      ),
                      Icon(Icons.shopping_cart_outlined, size: 20, color: Colors.green),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}