import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/supabase_client.dart';

class ProfileSummary extends StatelessWidget {
  const ProfileSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final user = supabase.auth.currentUser;
    final email = user?.email ?? '';
    final name = _displayName(user?.userMetadata, email);

    return Column(
      spacing: 16,
      children: [
        Container(
          width: 80,
          height: 80,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: scheme.primary,
            shape: BoxShape.circle,
          ),
          child: Text(
            _initials(name),
            maxLines: 1,
            style: theme.textTheme.labelMedium?.copyWith(
              color: scheme.onPrimary,
              fontSize: 28,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Column(
          spacing: 4,
          children: [
            Text(
              name,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              email,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ],
    );
  }

  static String _displayName(Map<String, dynamic>? metadata, String email) {
    final fromMeta = metadata?['full_name'] ?? metadata?['name'];
    if (fromMeta is String && fromMeta.trim().isNotEmpty) return fromMeta.trim();

    final local = email.split('@').first.replaceAll(RegExp(r'[._-]+'), ' ');
    final words = local.split(' ').where((w) => w.isNotEmpty);
    final capitalized = words
        .map((w) => w[0].toUpperCase() + w.substring(1))
        .join(' ');
    return capitalized.isEmpty ? 'Usuario' : capitalized;
  }

  static String _initials(String name) {
    final parts =
        name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.substring(0, math.min(2, parts.first.length)).toUpperCase();
    }
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}