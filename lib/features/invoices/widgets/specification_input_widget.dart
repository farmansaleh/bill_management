import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../shared/models/specification.dart';

/// Widget for adding/editing invoice specifications
class SpecificationInputWidget extends StatefulWidget {
  final List<Specification> specifications;
  final Function(List<Specification>) onSpecificationsChanged;

  const SpecificationInputWidget({
    super.key,
    required this.specifications,
    required this.onSpecificationsChanged,
  });

  @override
  State<SpecificationInputWidget> createState() => _SpecificationInputWidgetState();
}

class _SpecificationInputWidgetState extends State<SpecificationInputWidget> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _addSpecification() {
    if (_titleController.text.trim().isEmpty || 
        _descriptionController.text.trim().isEmpty) {
      return;
    }

    final newSpec = Specification(
      id: const Uuid().v4(),
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      createdAt: DateTime.now(),
    );

    final updatedList = [...widget.specifications, newSpec];
    widget.onSpecificationsChanged(updatedList);

    _titleController.clear();
    _descriptionController.clear();
  }

  void _removeSpecification(String id) {
    final updatedList = widget.specifications
        .where((spec) => spec.id != id)
        .toList();
    widget.onSpecificationsChanged(updatedList);
  }

  void _editSpecification(Specification spec) {
    showDialog(
      context: context,
      builder: (context) => _EditSpecificationDialog(
        specification: spec,
        onSave: (updatedSpec) {
          final updatedList = widget.specifications
              .map((s) => s.id == updatedSpec.id ? updatedSpec : s)
              .toList();
          widget.onSpecificationsChanged(updatedList);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Existing specifications list
        if (widget.specifications.isNotEmpty) ...[
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.outline),
              borderRadius: BorderRadius.circular(AppDimensions.radius8),
            ),
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(AppDimensions.padding12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer.withOpacity(0.2),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(AppDimensions.radius8),
                      topRight: Radius.circular(AppDimensions.radius8),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          'Specification',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          'Description',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 50),
                    ],
                  ),
                ),
                // Specifications
                ...widget.specifications.map((spec) => Container(
                  padding: const EdgeInsets.all(AppDimensions.padding12),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(color: AppColors.outline),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          spec.title,
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.spacing8),
                      Expanded(
                        flex: 3,
                        child: Text(
                          spec.description,
                          style: AppTextStyles.bodySmall,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, size: 18),
                            onPressed: () => _editSpecification(spec),
                            color: AppColors.primary,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.delete, size: 18),
                            onPressed: () => _removeSpecification(spec.id),
                            color: AppColors.error,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                        ],
                      ),
                    ],
                  ),
                )),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spacing16),
        ],

        // Add new specification row
        Container(
          padding: const EdgeInsets.all(AppDimensions.padding12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(color: AppColors.outline),
            borderRadius: BorderRadius.circular(AppDimensions.radius8),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _titleController,
                      decoration: InputDecoration(
                        hintText: 'e.g., Aluminium Section',
                        labelText: 'Specification',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppDimensions.radius8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.padding12,
                          vertical: AppDimensions.padding8,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacing12),
                  Expanded(
                    flex: 3,
                    child: TextField(
                      controller: _descriptionController,
                      decoration: InputDecoration(
                        hintText: 'e.g., Kailco Royal Company',
                        labelText: 'Description',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppDimensions.radius8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.padding12,
                          vertical: AppDimensions.padding8,
                        ),
                      ),
                      onSubmitted: (_) => _addSpecification(),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacing8),
                  ElevatedButton.icon(
                    onPressed: _addSpecification,
                    icon: const Icon(Icons.add),
                    label: const Text('Add'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.onPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Dialog for editing specification
class _EditSpecificationDialog extends StatefulWidget {
  final Specification specification;
  final Function(Specification) onSave;

  const _EditSpecificationDialog({
    required this.specification,
    required this.onSave,
  });

  @override
  State<_EditSpecificationDialog> createState() => _EditSpecificationDialogState();
}

class _EditSpecificationDialogState extends State<_EditSpecificationDialog> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.specification.title);
    _descriptionController = TextEditingController(text: widget.specification.description);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _save() {
    if (_titleController.text.trim().isEmpty || 
        _descriptionController.text.trim().isEmpty) {
      return;
    }

    final updatedSpec = widget.specification.copyWith(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
    );

    widget.onSave(updatedSpec);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Specification'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Specification',
              hintText: 'e.g., Aluminium Section',
            ),
          ),
          const SizedBox(height: AppDimensions.spacing16),
          TextField(
            controller: _descriptionController,
            decoration: const InputDecoration(
              labelText: 'Description',
              hintText: 'e.g., Kailco Royal Company',
            ),
            maxLines: 2,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

