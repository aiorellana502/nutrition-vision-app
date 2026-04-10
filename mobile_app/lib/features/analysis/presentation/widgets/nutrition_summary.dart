import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/entities/food_item.dart';

class NutritionSummary extends StatelessWidget {
  final double totalCalories;
  final List<FoodItem> items;

  const NutritionSummary({
    super.key,
    required this.totalCalories,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final totalProtein = items.fold(0.0, (sum, item) => sum + item.protein);
    final totalCarbs = items.fold(0.0, (sum, item) => sum + item.carbohydrates);
    final totalFat = items.fold(0.0, (sum, item) => sum + item.fat);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nutrition Summary',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Center(
              child: Column(
                children: [
                  Text(
                    totalCalories.toCaloriesString(),
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          color: AppColors.calories,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    'Total Calories',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMacroColumn(
                  context,
                  'Protein',
                  totalProtein,
                  AppColors.protein,
                ),
                _buildMacroColumn(
                  context,
                  'Carbs',
                  totalCarbs,
                  AppColors.carbs,
                ),
                _buildMacroColumn(
                  context,
                  'Fat',
                  totalFat,
                  AppColors.fat,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMacroColumn(
    BuildContext context,
    String label,
    double value,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              value.toGramsString(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}