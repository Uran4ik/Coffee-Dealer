import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import 'package:coffee_dealer/theme/app_color.dart';
import '../theme/app_text_styles.dart';
import '../widgets/gradient_button.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback onLoginSuccess;
  final VoidCallback onRegisterTap;

  const LoginPage({
    super.key,
    required this.onLoginSuccess,
    required this.onRegisterTap,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController phoneController = TextEditingController();

  void tryLogin() {
    if (phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Пожалуйста, введите номер телефона")),
      );
      return;
    }
    widget.onLoginSuccess(); // успешно вошли
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 60),
              const Text("Coffee", style: AppTextStyles.title),
              const Text("Dealer", style: AppTextStyles.title),
              const SizedBox(height: 15),
              Image.asset("lib/assets/icons/logo_dealer.png", height: 85),
              const SizedBox(height: 40),

              SizedBox(
                width: 260,
                child: IntlPhoneField(
                  controller: phoneController,
                  initialCountryCode: 'RU',
                  decoration: InputDecoration(
                    hintText: 'Телефон',
                    filled: true,
                    fillColor: AppColors.inputFill,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                      borderSide: const BorderSide(color: Colors.black),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              GradientButton(
                text: "Войти",
                onTap: tryLogin,
              ),

              const SizedBox(height: 10),

              GestureDetector(
                onTap: widget.onRegisterTap,
                child: const Text(
                  "Нет аккаунта? Зарегистрируйся!",
                  style: AppTextStyles.link,
                ),
              ),

              const SizedBox(height: 70),

              GradientButton(
                text: "FAQ",
                width: 200,
                onTap: () {},
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}