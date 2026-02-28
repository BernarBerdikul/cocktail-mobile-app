import 'package:flutter/material.dart';

/// Bottom sheet для фильтрации коктейлей
///
/// Позволяет пользователю выбрать категорию и тип алкоголя
/// для фильтрации списка коктейлей
class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({
    super.key,
    this.selectedCategory,
    this.selectedAlcoholic,
  });

  final String? selectedCategory;
  final String? selectedAlcoholic;

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  String? _selectedCategory;
  String? _selectedAlcoholic;

  // Доступные категории коктейлей из TheCocktailDB API
  static const List<String> _categories = [
    'Ordinary Drink',
    'Cocktail',
    'Shake',
    'Other / Unknown',
    'Cocoa',
    'Shot',
    'Coffee / Tea',
    'Homemade Liqueur',
    'Punch / Party Drink',
    'Beer',
    'Soft Drink',
  ];

  // Типы алкоголя
  static const List<String> _alcoholicTypes = [
    'Alcoholic',
    'Non alcoholic',
    'Optional alcohol',
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.selectedCategory;
    _selectedAlcoholic = widget.selectedAlcoholic;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Заголовок
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Фильтры',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Категория
          Text(
            'Категория',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _categories.map((category) {
              final isSelected = _selectedCategory == category;
              return FilterChip(
                label: Text(category),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    _selectedCategory = selected ? category : null;
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Тип алкоголя
          Text(
            'Тип алкоголя',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _alcoholicTypes.map((type) {
              final isSelected = _selectedAlcoholic == type;
              return FilterChip(
                label: Text(type),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    _selectedAlcoholic = selected ? type : null;
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Кнопки действий
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _selectedCategory = null;
                      _selectedAlcoholic = null;
                    });
                  },
                  child: const Text('Сбросить'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () {
                    Navigator.of(context).pop({
                      'category': _selectedCategory,
                      'alcoholic': _selectedAlcoholic,
                    });
                  },
                  child: const Text('Применить'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
