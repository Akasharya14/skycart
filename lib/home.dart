import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'product_Details.dart';
import 'products_provider.dart';
import 'cart_page.dart';
import 'cart_provider.dart';
import 'favorite_page.dart';
import 'profile_page.dart';
import 'search_history_provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  String selectedCategory = "All";
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<ProductsProvider>(context, listen: false).fetchProducts());
  }

  @override
  Widget build(BuildContext context) {
    final categories = [
      {"title": "All", "icon": Icons.clear_all_sharp, "color": Colors.blue[900]},
      {"title": "Shoes", "icon": FontAwesomeIcons.socks, "color": Colors.deepPurple},
      {"title": "Clothes", "icon": FontAwesomeIcons.shirt, "color": Colors.orange},
      {"title": "Electronics", "icon": Icons.devices_other, "color": Colors.amber},
      {"title": "Furniture", "icon": FontAwesomeIcons.bed, "color": Colors.pink},
      {"title": "Miscellaneous", "icon": FontAwesomeIcons.boxOpen, "color": Colors.greenAccent},
    ];

    final productsProvider = Provider.of<ProductsProvider>(context);
    final query = _searchController.text.trim().toLowerCase();

    final filteredProducts = productsProvider.products.where((p) {
      final matchesCategory = selectedCategory == "All" ||
          p.category.toLowerCase() == selectedCategory.toLowerCase();
      final matchesSearch =
          query.isEmpty || p.title.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();

    final pages = [
      /// ---------------- Home Page ----------------
      Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            "SkyCart",
            style: TextStyle(
              color: Colors.blue[900],
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, __, ___) => CartScreen(),
                        transitionsBuilder: (context, animation, secAnimation, child) {
                          return FadeTransition(opacity: animation, child: child);
                        },
                      ),
                    );
                  },
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Consumer<CartProvider>(
                    builder: (context, cartProvider, child) {
                      return cartProvider.cartItems.isNotEmpty
                          ? Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          "${cartProvider.cartItems.length}",
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                          ),
                        ),
                      )
                          : const SizedBox();
                    },
                  ),
                )
              ],
            ),
          ],
        ),
        body: Column(
          children: [
            /// 🔹 Search bar fix (scroll नहीं होगा)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                  labelText: "Search...",
                  prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                ),
                onSubmitted: (value) {
                  if (value.trim().isNotEmpty) {
                    Provider.of<SearchHistoryProvider>(context, listen: false)
                        .addSearch(value.trim());
                    setState(() {});
                  }
                },
              ),
            ),

            /// 🔹 बाकी सब scroll होगा
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(top: 10, right: 15, left: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Categories
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Categories",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: Colors.blue[900],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          final category = categories[index];
                          final isSelected =
                              selectedCategory == category["title"];

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedCategory = category["title"] as String;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              width: 110,
                              margin: const EdgeInsets.only(right: 12),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: (category["color"] as Color)
                                    .withOpacity(isSelected ? 1.0 : 0.6),
                                borderRadius: BorderRadius.circular(18),
                                border: isSelected
                                    ? Border.all(color: Colors.white, width: 8)
                                    : null,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 9,
                                    offset: const Offset(10, 10),
                                  )
                                ],
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    category["icon"] as IconData,
                                    size: 35,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    category["title"] as String,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Products
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "All Products",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[900],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    if (productsProvider.isLoading)
                      const Center(child: CircularProgressIndicator())
                    else
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        child: filteredProducts.isEmpty
                            ? const Text("No products available")
                            : GridView.builder(
                          key: ValueKey(filteredProducts.length),
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: filteredProducts.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.75,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                          itemBuilder: (context, index) {
                            final product = filteredProducts[index];
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  PageRouteBuilder(
                                    pageBuilder: (_, __, ___) =>
                                        ProductDetailScreen(product: product),
                                    transitionsBuilder: (context, animation, secAnimation, child) {
                                      return SlideTransition(
                                        position: Tween<Offset>(
                                          begin: const Offset(1, 0),
                                          end: Offset.zero,
                                        ).animate(animation),
                                        child: child,
                                      );
                                    },
                                  ),
                                );
                              },
                              child: Card(
                                elevation: 3,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Hero(
                                        tag: product.id,
                                        child: Image.network(product.image,
                                            fit: BoxFit.cover),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        product.title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                      child: Text("\$${product.price}"),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      const FavoritePage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: pages[_currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
