import 'package:flutter/material.dart';

import '../../data/app_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/category_chip.dart';

class CategoriesRow extends StatelessWidget {
  const CategoriesRow({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = AppData.categories;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Categories',
                style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
            Text('See All',
                style:
                TextStyle(color: AppColors.primary, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: categories
              .take(2)
              .map((c) => CategoryChip(category: c))
              .toList(),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: categories
              .skip(2)
              .take(2)
              .map((c) => CategoryChip(category: c))
              .toList(),
        ),
      ],
    );
  }
}