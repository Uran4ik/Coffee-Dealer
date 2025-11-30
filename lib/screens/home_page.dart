import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';
import '../widgets/category_selector.dart';
import '../widgets/drink_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final drinks = const [
    {
      "name": "Капучино",
      "price": "345",
      "volume": "300 мл",
      "img": "lib/assets/icons/capuchino.jpg"
    },
    {
      "name": "Латте",
      "price": "350",
      "volume": "300 мл",
      "img": "lib/assets/icons/latte.jpg"
    },
    {
      "name": "Малина Латте",
      "price": "430",
      "volume": "300 мл",
      "img": "lib/assets/icons/capuchino.jpg"
    },
    {
      "name": "Матча Латте",
      "price": "335",
      "volume": "300 мл",
      "img": "lib/assets/icons/latte.jpg"
    },
    {
      "name": "Малина Латте",
      "price": "430",
      "volume": "300 мл",
      "img": "lib/assets/icons/capuchino.jpg"
    },
    {
      "name": "Матча Латте",
      "price": "335",
      "volume": "300 мл",
      "img": "lib/assets/icons/latte.jpg"
    },
    {
      "name": "Малина Латте",
      "price": "430",
      "volume": "300 мл",
      "img": "lib/assets/icons/capuchino.jpg"
    },
    {
      "name": "Матча Латте",
      "price": "335",
      "volume": "300 мл",
      "img": "lib/assets/icons/latte.jpg"
    },
    {
      "name": "Малина Латте",
      "price": "430",
      "volume": "300 мл",
      "img": "lib/assets/icons/capuchino.jpg"
    },
    {
      "name": "Матча Латте",
      "price": "335",
      "volume": "300 мл",
      "img": "lib/assets/icons/latte.jpg"
    },
  ];


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: const Color(0xffF1D1AC),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Coffee Dealer", style: AppTextStyles.title),

            const SizedBox(height: 14),

            // Поле поиска
            TextField(
              decoration: InputDecoration(
                hintText: "Поиск",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            const CategorySelector(),

            const SizedBox(height: 12),

            // ПРОКРУЧИВАЕМЫЙ СПИСОК
            Expanded(
              child: ListView.builder(
                itemCount: drinks.length,
                itemBuilder: (context, i) {
                  return DrinkCard(
                    name: drinks[i]["name"]!,
                    price: drinks[i]["price"]!,
                    volume: drinks[i]["volume"]!,
                    img: drinks[i]["img"]!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
