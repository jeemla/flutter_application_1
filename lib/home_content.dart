
import 'package:flutter/material.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/meek/lipstick.jpg"),
          fit: BoxFit.cover,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          
          Spacer(flex: 1),
          
          Text(
            "مرحباً بكم في مكياجي",
            style: TextStyle(
                fontSize: 32,
                color: Color.fromARGB(255, 18, 17, 17),
                fontWeight: FontWeight.bold),
          ),
          
          SizedBox(height: 20),
          
          Text(
            "متجر متخصص في بيع منتجات الميك أب بجودة عالية وأسعار مناسبة. "
            "اختاري منتجك المفضل من مجموعتنا.",
            style: TextStyle(
              color: Color.fromARGB(255, 6, 6, 6),
              fontSize: 20,
            ),
            textAlign: TextAlign.center,
          ),
          
          Spacer(flex: 1),
        ],
      ),
    );
  }
}

