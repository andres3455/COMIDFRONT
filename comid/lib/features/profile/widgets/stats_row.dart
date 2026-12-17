import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({
    super.key,
    this.saved = 0,
    this.reviews = 0,
    this.following = 0,
  });

  final int saved;
  final int reviews;
  final int following;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        Expanded(child: _StatCard(value: saved, label: 'Guardados')),
        Expanded(child: _StatCard(value: reviews, label: 'Reseñas')),
        Expanded(child: _StatCard(value: following, label: 'Siguiendo')),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        spacing: 4,
        children: [
          Text(
            '$value',
            style: theme.textTheme.titleLarge?.copyWith(
              color: scheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: theme.textTheme.labelSmall
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}