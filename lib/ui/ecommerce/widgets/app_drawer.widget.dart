import 'package:flutter/material.dart';
import 'package:riverpod_app/ui/ecommerce/home.page.dart';
import 'package:riverpod_app/ui/ecommerce/products.page.dart';

class AppDrawer extends StatelessWidget {
  final String activePage;

  const AppDrawer({super.key, required this.activePage});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          // Premium Gradient Header
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.shade700, Colors.teal.shade300],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            currentAccountPicture: const CircleAvatar(
              backgroundImage: AssetImage('assets/images/avatar.png'),
            ),
            otherAccountsPictures: [
              CircleAvatar(
                backgroundColor: Colors.white.withAlpha(50),
                child: const Icon(Icons.store, color: Colors.white),
              ),
            ],
            accountName: const Text(
              "BahaeEddine Hafiane",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.white,
              ),
            ),
            accountEmail: const Text(
              "BahaeEddine.Hafiane@university.ma",
              style: TextStyle(fontSize: 14, color: Colors.white70),
            ),
          ),

          // Drawer Menu List
          ListTile(
            leading: Icon(
              Icons.home,
              color: activePage == 'home' ? Colors.teal.shade800 : Colors.grey,
            ),
            title: Text(
              "Home",
              style: TextStyle(
                fontSize: 16,
                fontWeight: activePage == 'home' ? FontWeight.bold : FontWeight.normal,
                color: activePage == 'home' ? Colors.teal.shade800 : Colors.black87,
              ),
            ),
            trailing: Icon(
              Icons.chevron_right,
              color: activePage == 'home' ? Colors.teal.shade800 : Colors.grey,
            ),
            selected: activePage == 'home',
            onTap: () {
              Navigator.pop(context); // Close drawer
              if (activePage != 'home') {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              }
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(
              Icons.shopping_cart,
              color: activePage == 'products' ? Colors.teal.shade800 : Colors.grey,
            ),
            title: Text(
              "Products",
              style: TextStyle(
                fontSize: 16,
                fontWeight: activePage == 'products' ? FontWeight.bold : FontWeight.normal,
                color: activePage == 'products' ? Colors.teal.shade800 : Colors.black87,
              ),
            ),
            trailing: Icon(
              Icons.chevron_right,
              color: activePage == 'products' ? Colors.teal.shade800 : Colors.grey,
            ),
            selected: activePage == 'products',
            onTap: () {
              Navigator.pop(context); // Close drawer
              if (activePage != 'products') {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const ProductsPage()),
                );
              }
            },
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "v1.0.0 (Clean Architecture)",
              style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
