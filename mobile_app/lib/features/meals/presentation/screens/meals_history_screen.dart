import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/error_view.dart';
import '../providers/meals_provider.dart';
import '../widgets/meal_list_item.dart';
import '../widgets/meal_filter_chip.dart';

class MealsHistoryScreen extends ConsumerStatefulWidget {
  const MealsHistoryScreen({super.key});

  @override
  ConsumerState<MealsHistoryScreen> createState() => _MealsHistoryScreenState();
}

class _MealsHistoryScreenState extends ConsumerState<MealsHistoryScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.week;

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    await ref.read(mealsProvider.notifier).loadMeals(date: _selectedDay);
  }

  @override
  Widget build(BuildContext context) {
    final mealsState = ref.watch(mealsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // TODO: Show filter options
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Calendar
          Card(
            margin: EdgeInsets.zero,
            shape: const RoundedRectangleBorder(),
            child: TableCalendar(
              firstDay: DateTime.now().subtract(const Duration(days: 365)),
              lastDay: DateTime.now(),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              calendarFormat: _calendarFormat,
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
                ref.read(mealsProvider.notifier).setDate(selectedDay);
              },
              onFormatChanged: (format) {
                setState(() {
                  _calendarFormat = format;
                });
              },
              calendarStyle: CalendarStyle(
                selectedDecoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                todayDecoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),

          // Category Filters
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  MealFilterChip(
                    label: 'All',
                    isSelected: mealsState.selectedCategory == null,
                    onSelected: () {
                      ref.read(mealsProvider.notifier).setCategory(null);
                    },
                  ),
                  const SizedBox(width: 8),
                  MealFilterChip(
                    label: 'Breakfast',
                    isSelected: mealsState.selectedCategory == 'breakfast',
                    onSelected: () {
                      ref.read(mealsProvider.notifier).setCategory('breakfast');
                    },
                  ),
                  const SizedBox(width: 8),
                  MealFilterChip(
                    label: 'Lunch',
                    isSelected: mealsState.selectedCategory == 'lunch',
                    onSelected: () {
                      ref.read(mealsProvider.notifier).setCategory('lunch');
                    },
                  ),
                  const SizedBox(width: 8),
                  MealFilterChip(
                    label: 'Dinner',
                    isSelected: mealsState.selectedCategory == 'dinner',
                    onSelected: () {
                      ref.read(mealsProvider.notifier).setCategory('dinner');
                    },
                  ),
                  const SizedBox(width: 8),
                  MealFilterChip(
                    label: 'Snack',
                    isSelected: mealsState.selectedCategory == 'snack',
                    onSelected: () {
                      ref.read(mealsProvider.notifier).setCategory('snack');
                    },
                  ),
                ],
              ),
            ),
          ),

          // Meals List
          Expanded(
            child: _buildMealsList(mealsState),
          ),
        ],
      ),
    );
  }

  Widget _buildMealsList(MealsState state) {
    if (state.isLoading) {
      return const LoadingIndicator();
    }

    if (state.error != null) {
      return ErrorView(
        message: state.error!,
        onRetry: _loadMeals,
      );
    }

    if (state.meals.isEmpty) {
      return EmptyState(
        title: 'No Meals Found',
        message: 'You haven\'t logged any meals for this date',
        icon: Icons.restaurant_menu,
        onAction: () => context.push('/capture'),
        actionText: 'Log a Meal',
      );
    }

    return RefreshIndicator(
      onRefresh: _loadMeals,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: state.meals.length,
        itemBuilder: (context, index) {
          final meal = state.meals[index];
          return MealListItem(
            meal: meal,
            onTap: () => context.push('/meal/${meal.id}'),
          );
        },
      ),
    );
  }
}