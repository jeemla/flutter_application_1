
import 'package:flutter/material.dart';
import 'product_details.dart';

class ProductsPage extends StatelessWidget {
  ProductsPage({super.key});

  final List products = [
    {
      "name": "فاونديشن",
      "price": "50 ريال",
      "image": "assets/images/meek/foundation.png"
    },
      {
      "name": "لوس باودر",
      "price": "55 ريال",
      "image": "assets/images/meek/los.jpg"
    },
      {
      "name": "هايلايتر",
      "price": "30 ريال",
      "image": "assets/images/meek/Hil.jpg"
    },
    {
      "name": "روج",
      "price": "25 ريال",
      "image": "assets/images/meek/lipstick.jpg"
    },
    {
      "name": "بلاشر",
      "price": "30 ريال",
      "image": "assets/images/meek/blush.jpg"
    },
    {
      "name": "ظلال عيون",
      "price": "40 ريال",
      "image": "assets/images/meek/eyeshadow.jpg"
    },
    {
      "name": "ماسكرا",
      "price": "35 ريال",
      "image": "assets/images/meek/mascara.jpg"
    },
    {
      "name": "بودرة",
      "price": "28 ريال",
      "image": "assets/images/meek/powder.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailsPage(
                  name: products[index]["name"],
                  price: products[index]["price"],
                  image: products[index]["image"],
                ),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: const Color.fromARGB(255, 247, 237, 237),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  products[index]["image"],
                  height: 80,
                ),
                const SizedBox(height: 10),
                Text(products[index]["name"],
                    style: const TextStyle(fontSize: 18)),
                Text(products[index]["price"],
                    style: const TextStyle(
                        fontSize: 16, color: Color.fromARGB(255, 26, 24, 24))),
              ],
            ),
          ),
        );
      },
    );
  }
}

