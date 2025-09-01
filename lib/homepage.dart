import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'favorite_page.dart';
import 'profile_page.dart';
import 'favorite_manager.dart';

class Homepage extends StatefulWidget {
  final String? email;
  const Homepage({super.key, this.email});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeContent(),
    const FavoritePage(),
    const Placeholder(),
    const Profilepage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/icons/Shop Icon.svg"),
            label: '',
          ),
           BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/icons/Chat bubble Icon.svg"),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: '',
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search product",
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                ),
              ),
            ),
            const SizedBox(width: 15),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(20),
              ),
              child: IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black54),
                onPressed: () {},
              ),
            ),
            const SizedBox(width: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(20),
              ),
              child: IconButton(
                icon: const Icon(Icons.notifications_none_rounded, color: Colors.black54),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 0.95,
                height: 120,
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                decoration: BoxDecoration(
                  color: const Color(0xFF4c3198),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "A Summer Surprise",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Cashback 20%",
                      style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildIconMenu("assets/icons/Flash Icon.svg","Flash \nDeal"),
                  buildIconMenu("assets/icons/Bill Icon.svg","Bill"),
                  buildIconMenu("assets/icons/Game Icon.svg","Game"),
                  buildIconMenu("assets/icons/Gift Icon.svg","Gift"),
                  buildIconMenu("assets/icons/Discover.svg","More"),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Special for you",
                      style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("See more", style: TextStyle(fontSize: 14, color: Colors.grey[400])),
                ],
              ),
              const SizedBox(height: 15),
              SizedBox(
                height: 150,
                child: PageView(
                  controller: PageController(viewportFraction: 0.95),
                  children: [
                    buildImageItem("assets/images/Image Banner 2.png", "Smart Phone", "18 Brands"),
                    buildImageItem("assets/images/Image Banner 3.png", "Fashion", "24 Brands"),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Popular Products",
                      style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold)),
                  Text("See more", style: TextStyle(fontSize: 14, color: Colors.grey[400])),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 250,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Container(
                      width: 160,
                      margin: const EdgeInsets.only(right: 20),
                      child: buildProductItem(context, "assets/images/Image Popular Product 1.png", "Wireless Controller\nfor PS4", 80),
                    ),
                    Container(
                      width: 160,
                      margin: const EdgeInsets.only(right: 10),
                      child: buildProductItem(context, "assets/images/Image Popular Product 2.png", "Nike Sport White-\nMon Pant", 50.5),
                    ),
                    Container(
                      width: 160,
                      margin: const EdgeInsets.only(right: 10),
                      child: buildProductItem(context, "assets/images/shoes2.png", "Shoes", 36.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildIconMenu(String iconPath, String title) {
    return SizedBox(
      width: 70,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: SvgPicture.asset(iconPath, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(fontSize: 15, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget buildImageItem(String imagePath, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 15,
            left: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        shadows: [Shadow(blurRadius: 4, color: Colors.black54, offset: Offset(1, 1))])),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.white, fontSize: 25)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildProductItem(BuildContext context, String imagePath, String title, double price) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.brown[50],
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 6, offset: const Offset(0, 4))],
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset(imagePath, height: 100, fit: BoxFit.contain),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("\$$price", style: const TextStyle(fontSize: 14, color: Colors.orange, fontWeight: FontWeight.bold)),
            IconButton(
              onPressed: () {
                final product = {"title": title, "image": imagePath, "price": price};

                if (!FavoriteManager.favorites.any((item) => item["title"] == product["title"])) {
                  FavoriteManager.favorites.add(product);
                } else {
                  FavoriteManager.favorites.removeWhere((item) => item["title"] == product["title"]);
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      FavoriteManager.favorites.any((item) => item["title"] == product["title"])
                          ? "$title added to favorites"
                          : "$title removed from favorites",
                    ),
                    duration: Duration(seconds: 1),
                  ),
                );

                // Refresh UI
                (context as Element).markNeedsBuild();
              },
              icon: Icon(
                FavoriteManager.favorites.any((item) => item["title"] == title)
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
