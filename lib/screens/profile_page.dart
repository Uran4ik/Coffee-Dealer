import 'package:flutter/material.dart';
import '../theme/app_color.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Мой Профиль", style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              )),

              const SizedBox(height: 24),

              Row(
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Имя фамилия", style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.gradientStart,
                        ),
                        child: const Text("Изменить"),
                      )
                    ],
                  )
                ],
              ),

              const SizedBox(height: 32),

              Row(
                children: const [
                  Icon(Icons.refresh, size: 28),
                  SizedBox(width: 12),
                  Text("История заказов", style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.w500)),
                  Spacer(),
                  Icon(Icons.chevron_right, size: 30)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
