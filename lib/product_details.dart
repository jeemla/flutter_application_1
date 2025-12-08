
import 'package:flutter/material.dart';

class ProductDetailsPage extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  const ProductDetailsPage({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: const Color.fromARGB(255, 227, 221, 224),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  image,
                  height: 270,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              Text(name,
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text("السعر: $price",
                  style: const TextStyle(
                      fontSize: 22,
                      color: Color.fromARGB(255, 231, 228, 228),
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 20),
              const Text(
                "وصف المنتج:\n"
                "جودة عالية ولمسة مميزة تعطي نتيجة احترافية.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              )
          
            ],
          ),
        ),
      ),
    );
  }
}
