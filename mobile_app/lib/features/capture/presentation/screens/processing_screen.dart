import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../../../analysis/presentation/providers/analysis_provider.dart';

class ProcessingScreen extends ConsumerStatefulWidget {
  final String jobId;

  const ProcessingScreen({
    super.key,
    required this.jobId,
  });

  @override
  ConsumerState<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends ConsumerState<ProcessingScreen> {
  @override
  void initState() {
    super.initState();
    _startPolling();
  }

  void _startPolling() {
    ref.read(analysisProvider.notifier).startPolling(widget.jobId);
  }

  @override
  void dispose() {
    ref.read(analysisProvider.notifier).stopPolling();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final analysisState = ref.watch(analysisProvider);

    // Navigate to result when complete
    ref.listen<AnalysisState>(analysisProvider, (previous, next) {
      if (next.status == 'completed' && mounted) {
        context.go('/result/${widget.jobId}');
      }
    });

    if (analysisState.status == 'failed') {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Analysis Failed'),
        ),
        body: ErrorView(
          message: analysisState.result?.errorMessage ?? analysisState.error ?? 'Analysis failed',
          onRetry: () => context.go('/capture'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analyzing...'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/capture'),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const LoadingIndicator(size: 60),
              const SizedBox(height: 32),
              Text(
                'Analyzing Your Meal',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Our AI is detecting food items and calculating nutrition...',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              if (analysisState.progress != null)
                Column(
                  children: [
                    LinearProgressIndicator(
                      value: analysisState.progress! / 100,
                      backgroundColor: AppColors.divider,
                      valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${analysisState.progress}%',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
