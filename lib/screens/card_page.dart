import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_color.dart';

class CardPage extends StatelessWidget {
  const CardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFFF6E4CA),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Иван Иванов", style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                )),

                const SizedBox(height: 8),

                const Text("0 баллов"),

                const SizedBox(height: 25),

                Image.asset(
                  "lib/assets/icons/barcode.png",
                  height: 120,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
