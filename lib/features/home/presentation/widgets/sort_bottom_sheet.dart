import 'package:flutter/material.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/values/app_strings.dart';

class SortOption {
  final String label;
  final String? sortBy;
  final String? order;

  const SortOption({
    required this.label,
    this.sortBy,
    this.order,
  });

  bool matches(String? currentSortBy, String? currentOrder) =>
      sortBy == currentSortBy && order == currentOrder;
}

class SortBottomSheet extends StatelessWidget {
  final String? currentSortBy;
  final String? currentOrder;
  final void Function(String? sortBy, String? order) onSortSelected;

  const SortBottomSheet({
    super.key,
    required this.currentSortBy,
    required this.currentOrder,
    required this.onSortSelected,
  });

  static const List<SortOption> _options = [
    SortOption(label: AppStrings.defaultSort),
    SortOption(
      label: AppStrings.priceLowToHigh,
      sortBy: 'price',
      order: 'asc',
    ),
    SortOption(
      label: AppStrings.priceHighToLow,
      sortBy: 'price',
      order: 'desc',
    ),
    SortOption(
      label: AppStrings.topRated,
      sortBy: 'rating',
      order: 'desc',
    ),
    SortOption(
      label: AppStrings.nameAZ,
      sortBy: 'title',
      order: 'asc',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              AppStrings.sortBy,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            ..._options.map((option) {
              final isSelected = option.matches(currentSortBy, currentOrder);
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  option.label,
                  style: TextStyle(
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? AppTheme.primary : AppTheme.textPrimary,
                  ),
                ),
                trailing: isSelected
                    ? const Icon(Icons.check_circle, color: AppTheme.primary)
                    : null,
                onTap: () {
                  Navigator.pop(context);
                  onSortSelected(option.sortBy, option.order);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
