import 'package:flutter/material.dart';

class CategorySelector extends StatefulWidget {
  const CategorySelector({super.key});

  @override
  State<CategorySelector> createState() => _CategorySelectorState();
}

class _CategorySelectorState extends State<CategorySelector> {
  int selected = 0;

  final categories = ["Классика", "Кофе-миксы", "Айс кофе"];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(categories.length, (i) {
        final isActive = selected == i;

        return GestureDetector(
          onTap: () => setState(() => selected = i),
          child: Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: BoxDecoration(
              color: isActive ? Colors.brown : Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              categories[i],
              style: TextStyle(
                color: isActive ? Colors.white : Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }),
    );
  }
}
