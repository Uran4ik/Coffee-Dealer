import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../widgets/input_field.dart';
import '../widgets/gradient_button.dart';
import 'package:coffee_dealer/theme/app_color.dart';
import '../theme/app_text_styles.dart';
import 'login_page.dart';


class RegisterPage extends StatefulWidget {
  final VoidCallback onRegisterSuccess;
  final VoidCallback onLoginTap;

  const RegisterPage({
    super.key,
    required this.onRegisterSuccess,
    required this.onLoginTap,
  });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController birthController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  void tryRegister() {
    if (nameController.text.trim().isEmpty ||
        birthController.text.trim().isEmpty ||
        genderController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Пожалуйста, заполните все поля")),
      );
      return;
    }
    widget.onRegisterSuccess(); // успешно зарегистрировались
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
              const SizedBox(height: 30),

              SizedBox(
                width: 260,
                child: InputField(controller: nameController, hint: "Имя"),
              ),
              const SizedBox(height: 12),

              SizedBox(
                width: 260,
                child: Row(
                  children: [
                    Expanded(
                      child: InputField(controller: birthController, hint: "Дата рождения"),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 80,
                      child: InputField(controller: genderController, hint: "Пол"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                width: 260,
                child: IntlPhoneField(
                  controller: phoneController,
                  initialCountryCode: 'RU',
                  decoration: InputDecoration(
                    hintText: 'Телефон',
                    filled: true,
                    fillColor: AppColors.inputFill,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                      borderSide: const BorderSide(color: Colors.black),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              GradientButton(
                text: "Зарегистрироваться",
                onTap: tryRegister,
              ),

              const SizedBox(height: 10),

              GestureDetector(
                onTap: widget.onLoginTap,
                child: const Text(
                  "У меня уже есть аккаунт",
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
