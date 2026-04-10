import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../domain/entities/food_item.dart';
import '../providers/analysis_provider.dart';

class ManualCorrectionScreen extends ConsumerStatefulWidget {
  final String jobId;

  const ManualCorrectionScreen({
    super.key,
    required this.jobId,
  });

  @override
  ConsumerState<ManualCorrectionScreen> createState() =>
      _ManualCorrectionScreenState();
}

class _ManualCorrectionScreenState extends ConsumerState<ManualCorrectionScreen> {
  late List<FoodItem> _editedItems;
  final List<GlobalKey<FormState>> _formKeys = [];

  @override
  void initState() {
    super.initState();
    final result = ref.read(analysisProvider).result;
    _editedItems = result?.detectedItems.toList() ?? [];
    
    for (var i = 0; i < _editedItems.length; i++) {
      _formKeys.add(GlobalKey<FormState>());
    }
  }

  void _updateItem(int index, FoodItem updatedItem) {
    setState(() {
      _editedItems[index] = updatedItem;
    });
  }

  void _removeItem(int index) {
    setState(() {
      _editedItems.removeAt(index);
      _formKeys.removeAt(index);
    });
  }

  Future<void> _saveCorrections() async {
    // Validate all forms
    bool allValid = true;
    for (var formKey in _formKeys) {
      if (formKey.currentState?.validate() ?? false) {
        formKey.currentState?.save();
      } else {
        allValid = false;
      }
    }

    if (!allValid) {
      context.showSnackBar('Please fix all errors', isError: true);
      return;
    }

    try {
      await ref.read(analysisProvider.notifier).applyManualCorrection(
            widget.jobId,
            _editedItems,
          );

      if (mounted) {
        Navigator.of(context).pop();
        context.showSnackBar('Corrections saved successfully!');
      }
    } catch (e) {
      if (mounted) {
        context.showSnackBar(e.toString(), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Items'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // TODO: Add new item dialog
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _editedItems.length,
        itemBuilder: (context, index) {
          return _buildEditItemCard(index);
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: CustomButton(
            text: 'Save Changes',
            onPressed: _saveCorrections,
            icon: Icons.save,
          ),
        ),
      ),
    );
  }

  Widget _buildEditItemCard(int index) {
    final item = _editedItems[index];

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKeys[index],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Item ${index + 1}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _removeItem(index),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Food Name',
                hint: 'Enter food name',
                validator: (value) => Validators.required(value, 'Food name'),
                onChanged: (value) {
                  _updateItem(index, item.copyWith(foodName: value));
                },
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Portion (grams)',
                hint: 'Enter portion in grams',
                keyboardType: TextInputType.number,
                validator: Validators.positiveNumber,
                onChanged: (value) {
                  final grams = double.tryParse(value);
                  if (grams != null) {
                    _updateItem(index, item.copyWith(portionGrams: grams));
                  }
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Calories',
                      keyboardType: TextInputType.number,
                      validator: Validators.positiveNumber,
                      onChanged: (value) {
                        final calories = double.tryParse(value);
                        if (calories != null) {
                          _updateItem(index, item.copyWith(calories: calories));
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      label: 'Protein (g)',
                      keyboardType: TextInputType.number,
                      validator: Validators.number,
                      onChanged: (value) {
                        final protein = double.tryParse(value);
                        if (protein != null) {
                          _updateItem(index, item.copyWith(protein: protein));
                        }
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Carbs (g)',
                      keyboardType: TextInputType.number,
                      validator: Validators.number,
                      onChanged: (value) {
                        final carbs = double.tryParse(value);
                        if (carbs != null) {
                          _updateItem(index, item.copyWith(carbohydrates: carbs));
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      label: 'Fat (g)',
                      keyboardType: TextInputType.number,
                      validator: Validators.number,
                      onChanged: (value) {
                        final fat = double.tryParse(value);
                        if (fat != null) {
                          _updateItem(index, item.copyWith(fat: fat));
                        }
                      },
                    ),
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
