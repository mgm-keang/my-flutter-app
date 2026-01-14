import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:keang1/models/product_model.dart';
import 'package:keang1/services/prodct_service.dart'; // Keep your spelling
import 'detailPage/detail_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _productServe = ProductService();
  List<Welcome> listData = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _getData();
  }

  // Fetch data from API
  _getData() async {
    print("--- STARTING DATA FETCH ---");
    try {
      var data = await _productServe.getAllProducts();

      if (data == null || data.isEmpty) {
        print("WARNING: API returned 0 items.");
      } else {
        print("SUCCESS: Loaded ${data.length} items.");
      }

      setState(() {
        listData = data ?? [];
        isLoading = false;
        errorMessage = null;
      });
    } catch (e) {
      print("ERROR: $e");
      setState(() {
        isLoading = false;
        errorMessage = "Error: Could not load products.\nCheck console.";
        listData = [];
      });
    }
  }

  // 1. Static Categories Data
  final List<Map<String, dynamic>> categories = [
    {
      "icon": "https://cdn-icons-png.flaticon.com/512/2909/2909808.png",
      "text": "Vegetables",
    },
    {
      "icon": "https://cdn-icons-png.flaticon.com/512/737/737967.png",
      "text": "Fast Food",
    },
    {
      "icon": "https://cdn-icons-png.flaticon.com/512/2515/2515263.png",
      "text": "Foods",
    },
    {
      "icon": "https://cdn-icons-png.flaticon.com/512/3050/3050130.png",
      "text": "Drinks",
    },
    {
      "icon": "https://cdn-icons-png.flaticon.com/512/415/415733.png",
      "text": "Fruit",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], // Slightly off-white background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: ListView(
            children: [
              // Banner Section
              _buildBanner(),
              SizedBox(height: 15),

              // Categories Header
              _buildCategoryHeader(),
              SizedBox(height: 10),

              // Categories List
              _buildCategoryList(),
              SizedBox(height: 15),

              // Products Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Products",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text("See All", style: TextStyle(color: Colors.blue)),
                ],
              ),
              SizedBox(height: 10),

              // Products Grid (Main Logic)
              _buildProductGrid(),
            ],
          ),
        ),
      ),
    );
  }

  // --- Grid Logic ---
  Widget _buildProductGrid() {
    // 1. Loading State
    if (isLoading) {
      return Container(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    // 2. Error State
    if (errorMessage != null) {
      return Container(
        height: 100,
        child: Center(
            child: Text(errorMessage!, style: TextStyle(color: Colors.red))),
      );
    }

    // 3. Empty State
    if (listData.isEmpty) {
      return Container(
        height: 100,
        child: Center(child: Text("No products found.")),
      );
    }

    // 4. Success State - Grid
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(), // Disable grid scrolling, let ListView handle it
      itemCount: listData.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 0.75, // Adjusted to prevent overflow
      ),
      itemBuilder: (context, index) {
        final item = listData[index];

        return GestureDetector(
          onTap: () {
            // FIX: Navigate and pass formatted data
            Navigator.pushNamed(
              context,
              DetailPage.routeName,
              arguments: {
                // Ensure these keys match what DetailPage is looking for
                "title": item.title,
                "price": item.price,
                "image": item.image,
                "description": item.description,

                // IMPORTANT: Convert the List of Objects to List of Maps
                // This allows DetailPage to access data['relatedProducts'][i]['title']
                "relatedProducts": listData.map((e) => {
                  "title": e.title,
                  "price": e.price,
                  "image": e.image,
                  "description": e.description,
                }).toList(),
              },
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 5,
                  spreadRadius: 2,
                ),
              ],
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image Section
                Expanded(
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(10),
                        child: Image.network(
                          item.image ?? "",
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              Center(child: Icon(Icons.broken_image, size: 40, color: Colors.grey)),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Icon(Icons.favorite_border, size: 24, color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                // Details Section
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: List.generate(
                            5, (index) => Icon(Icons.star, size: 14, color: Colors.amber)),
                      ),
                      SizedBox(height: 5),
                      Text(
                        item.title ?? "No Name",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "\$${item.price}",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Icon(Icons.add_circle, color: Colors.green, size: 24),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- Helper Widgets ---

  Widget _buildBanner() {
    return Container(
      clipBehavior: Clip.antiAlias,
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Image.network(
        "https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg", // Example banner
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            Center(child: Icon(Icons.broken_image)),
      ),
    );
  }

  Widget _buildCategoryHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Shop by Categories",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text("See All", style: TextStyle(color: Colors.blue)),
      ],
    );
  }

  Widget _buildCategoryList() {
    return Container(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) => SizedBox(width: 15),
        itemBuilder: (context, index) {
          return CategoryItem(
            imagePath: categories[index]["icon"],
            label: categories[index]["text"],
          );
        },
      ),
    );
  }
}

// --- Custom Category Widget ---
class CategoryItem extends StatelessWidget {
  final String imagePath;
  final String label;

  const CategoryItem({required this.imagePath, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 65,
          width: 65,
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade200),
              boxShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5)
              ]
          ),
          child: Image.network(
            imagePath,
            errorBuilder: (context, error, stackTrace) => Icon(Icons.error, size: 20),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}