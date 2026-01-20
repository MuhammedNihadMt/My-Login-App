
import 'package:flutter/material.dart';
import 'package:testapp/login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> dresses = const [
    {
      "name": "Casual Shirt",
      "price": "₹799",
      "image": "assets/images/OIP.jpg"
    },
    {
      "name": "Formal Shirt",
      "price": "₹1,299",
      "image": "assets/images/formal.jpg"
    },
    {
      "name": "Jeans Pant",
      "price": "₹1,499",
      "image": "assets/images/jeans.jpg"
    },
    {
      "name": "Kurta",
      "price": "₹999",
      "image":"assets/images/kurta.jpg"
    },
    {
      "name": "T-Shirt",
      "price": "₹599",
      "image": "assets/images/tshirt.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
              );
            },
          ),
        ],
      ),

      
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: dresses.length,
              itemBuilder: (context, index) {
                return
                
                   ListTile(
                    leading: Image.asset(
                      dresses[index]["image"]!,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                    title: Text(dresses[index]["name"]!),
                    subtitle: Text(dresses[index]["price"]!),
                    trailing: const Icon(Icons.shopping_cart),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


