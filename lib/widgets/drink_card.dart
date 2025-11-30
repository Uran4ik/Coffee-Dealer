import 'package:flutter/material.dart';

class DrinkCard extends StatelessWidget {
  final String name;
  final String price;
  final String volume;
  final String img;

  const DrinkCard({
    super.key,
    required this.name,
    required this.price,
    required this.volume,
    required this.img,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Image.asset(img, height: 90),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              )),
              Text(volume),
              const SizedBox(height: 8),
              Text(
                "$price ₽",
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.favorite_border),
        ],
      ),
    );
  }
}
