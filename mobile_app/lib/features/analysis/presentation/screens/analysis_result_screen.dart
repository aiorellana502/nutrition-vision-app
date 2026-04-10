import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../../../../shared/widgets/error_view.dart';
import '../providers/analysis_provider.dart';
import '../widgets/food_item_card.dart';
import '../widgets/nutrition_summary.dart';
import '../widgets/confidence_indicator.dart';

class AnalysisResultScreen extends ConsumerStatefulWidget {
  final String jobId;

  const AnalysisResultScreen({
    super.key,
    required this.jobId,
  });

  @override
  ConsumerState<AnalysisResultScreen> createState() => _AnalysisResultScreenState();
}

class _AnalysisResultScreenState extends ConsumerState<AnalysisResultScreen> {
  @override
  void initState() {
    super.initState();

    final analysisState = ref.read(analysisProvider);
    final hasCurrentCompletedResult =
        analysisState.result?.jobId == widget.jobId &&
        analysisState.status == 'completed';

    if (!hasCurrentCompletedResult) {
      _loadResult();
    }
  }

  Future<void> _loadResult() async {
    await ref.read(analysisProvider.notifier).getAnalysisStatus(widget.jobId);
  }

  Future<void> _handleConfirm() async {
    try {
      await ref.read(analysisProvider.notifier).confirmAnalysis(widget.jobId);
      
      if (mounted) {
        context.go('/home');
        context.showSnackBar('Meal saved successfully!');
      }
    } catch (e) {
      if (mounted) {
        context.showSnackBar(e.toString(), isError: true);
      }
    }
  }

  void _handleEditItem() {
    context.push('/correction/${widget.jobId}');
  }

  @override
  Widget build(BuildContext context) {
    final analysisState = ref.watch(analysisProvider);
    final result = analysisState.result?.jobId == widget.jobId
        ? analysisState.result
        : null;

    if (analysisState.isLoading && result == null) {
      return const Scaffold(
        body: LoadingIndicator(),
      );
    }

    if (analysisState.error != null && result == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Analysis Result')),
        body: ErrorView(
          message: analysisState.error!,
          onRetry: _loadResult,
        ),
      );
    }

    if (result == null) {
      return const Scaffold(
        body: LoadingIndicator(),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analysis Result'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _handleEditItem,
            tooltip: 'Edit Items',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Confidence Indicator
            ConfidenceIndicator(
              confidence: result.overallConfidence,
            ),

            // Nutrition Summary
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: NutritionSummary(
                totalCalories: result.totalCalories,
                items: result.detectedItems,
              ),
            ),

            // Detected Items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Detected Items (${result.detectedItems.length})',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 12),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: result.detectedItems.length,
              itemBuilder: (context, index) {
                final item = result.detectedItems[index];
                return FoodItemCard(
                  item: item,
                  onTap: _handleEditItem,
                );
              },
            ),

            const SizedBox(height: 24),

            // Action Buttons
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  CustomButton(
                    text: 'Save Meal',
                    onPressed: _handleConfirm,
                    icon: Icons.check,
                  ),
                  const SizedBox(height: 12),
                  CustomButton(
                    text: 'Make Corrections',
                    type: ButtonType.outline,
                    onPressed: _handleEditItem,
                    icon: Icons.edit,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
