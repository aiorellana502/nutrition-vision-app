import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ConfidenceIndicator extends StatelessWidget {
  final double confidence;

  const ConfidenceIndicator({
    super.key,
    required this.confidence,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (confidence * 100).toInt();
    final color = _getColor(confidence);

    return Container(
      padding: const EdgeInsets.all(16.0),
      color: color.withOpacity(0.1),
      child: Row(
        children: [
          Icon(
            _getIcon(confidence),
            color: color,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Analysis Confidence',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  _getMessage(confidence),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
          Text(
            '$percentage%',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }

  Color _getColor(double confidence) {
    if (confidence >= 0.8) return AppColors.success;
    if (confidence >= 0.6) return AppColors.warning;
    return AppColors.error;
  }

  IconData _getIcon(double confidence) {
    if (confidence >= 0.8) return Icons.check_circle;
    if (confidence >= 0.6) return Icons.info;
    return Icons.warning;
  }

  String _getMessage(double confidence) {
    if (confidence >= 0.8) {
      return 'High confidence - Results are likely accurate';
    } else if (confidence >= 0.6) {
      return 'Medium confidence - Please review the results';
    } else {
      return 'Low confidence - Manual correction recommended';
    }
  }
}