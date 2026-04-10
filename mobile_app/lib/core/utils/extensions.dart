import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String capitalizeWords() {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize()).join(' ');
  }
}

extension DateTimeExtension on DateTime {
  String toDateString() {
    return DateFormat('yyyy-MM-dd').format(this);
  }

  String toTimeString() {
    return DateFormat('HH:mm:ss').format(this);
  }

  String toDisplayDate() {
    return DateFormat('MMM dd, yyyy').format(this);
  }

  String toDisplayDateTime() {
    return DateFormat('MMM dd, yyyy HH:mm').format(this);
  }

  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  bool isToday() {
    final now = DateTime.now();
    return isSameDay(now);
  }

  bool isYesterday() {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return isSameDay(yesterday);
  }
}

extension BuildContextExtension on BuildContext {
  // Theme
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;

  // MediaQuery
  Size get screenSize => MediaQuery.of(this).size;
  double get screenWidth => screenSize.width;
  double get screenHeight => screenSize.height;
  EdgeInsets get viewPadding => MediaQuery.of(this).viewPadding;
  EdgeInsets get viewInsets => MediaQuery.of(this).viewInsets;

  // Navigation
  void pop<T>([T? result]) => Navigator.of(this).pop(result);
  
  // Snackbar
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? theme.colorScheme.error : null,
      ),
    );
  }
}

extension DoubleExtension on double {
  String toCaloriesString() {
    return '${toStringAsFixed(0)} cal';
  }

  String toGramsString() {
    return '${toStringAsFixed(1)}g';
  }

  String toPercentString() {
    return '${(this * 100).toStringAsFixed(0)}%';
  }
}