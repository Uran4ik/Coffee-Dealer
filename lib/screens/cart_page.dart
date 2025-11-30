import 'package:flutter/material.dart';
import '../theme/app_color.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

final List<Map<String, dynamic>> cartItems = const [
  {
    "name": "Капучино 300 мл",
    "price": 345,
    "img": "lib/assets/icons/capuchino.jpg"
  },
  {
    "name": "Капучино 300 мл",
    "price": 345,
    "img": "lib/assets/icons/capuchino.jpg"
  },
  {
    "name": "Капучино 300 мл",
    "price": 345,
    "img": "lib/assets/icons/capuchino.jpg"
  },
];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: const [
                  BackButton(),
                  SizedBox(width: 8),
                  Text("Корзина", style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  )),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, i) {
                  final item = cartItems[i];

                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Image.asset(item["img"]!, height: 65),
                        const SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item["name"]!, style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            )),
                            const SizedBox(height: 4),
                            Text("${item["price"]} ₽"),
                          ],
                        ),
                        const Spacer(),
                        const Icon(Icons.remove_circle_outline),
                      ],
                    ),
                  );
                },
              ),
            ),

            Container(
              height: 120,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.gradientStart, AppColors.gradientEnd],
                ),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  const Text("Итого", style: TextStyle(fontSize: 18, color: Colors.white)),
                  const SizedBox(height: 6),
                  const Text("300 ₽", style: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text("Оплатить"),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
