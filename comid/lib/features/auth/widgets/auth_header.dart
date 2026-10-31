import 'package:material_ui/material_ui.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      spacing: 16,
      children: [
        Container(
          width: 80,
          height: 80,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: scheme.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            'COMID',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Column(
          spacing: 4,
          children: [
            Text(
              '¡Bienvenido de nuevo!',
              style: theme.textTheme.headlineMedium,
            ),
            Text(
              'Inicia sesión para descubrir y disfrutar de COMID',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ],
    );
  }
}