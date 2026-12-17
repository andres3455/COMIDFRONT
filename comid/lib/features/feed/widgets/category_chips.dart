import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _categories = [
    ('Todos', Icons.grid_view_rounded),
    ('Casera', Icons.home_rounded),
    ('Postres', Icons.icecream_rounded),
    ('Bebidas', Icons.local_cafe_rounded),
    ('Snacks', Icons.fastfood_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: 8,
        children: [
          for (var i = 0; i < _categories.length; i++)
            ChoiceChip(
              showCheckmark: false,
              selected: i == selectedIndex,
              selectedColor: scheme.primary,
              avatar: Icon(
                _categories[i].$2,
                size: 16,
                color: i == selectedIndex
                    ? scheme.onPrimary
                    : scheme.onSurfaceVariant,
              ),
              label: Text(_categories[i].$1),
              labelStyle: TextStyle(
                color: i == selectedIndex ? scheme.onPrimary : scheme.onSurface,
              ),
              onSelected: (_) => onSelected(i),
            ),
        ],
      ),
    );
  }
}