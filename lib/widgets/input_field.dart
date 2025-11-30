import 'package:flutter/material.dart'; 
import 'package:coffee_dealer/theme/app_color.dart';

class InputField extends StatelessWidget {
  final String hint;
  final double height;
  final TextEditingController? controller; // добавляем контроллер

  const InputField({
    super.key,
    required this.hint,
    this.height = 42,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: TextField(
        controller: controller, // прокидываем сюда
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: AppColors.inputFill,
          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: AppColors.inputBorder),
            borderRadius: BorderRadius.circular(9),
          ),
        ),
      ),
    );
  }
}
