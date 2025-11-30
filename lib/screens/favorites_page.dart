import 'package:flutter/material.dart';
import '../widgets/drink_card.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_color.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  final favorites = const [
    {
      "name": "Малиновый Латте",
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
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Избранное", style: AppTextStyles.title),

              const SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  itemCount: favorites.length,
                  itemBuilder: (context, i) {
                    return DrinkCard(
                      name: favorites[i]["name"]!,
                      price: favorites[i]["price"]!,
                      volume: favorites[i]["volume"]!,
                      img: favorites[i]["img"]!,
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
