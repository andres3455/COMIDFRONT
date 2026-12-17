import 'package:material_ui/material_ui.dart';
import 'comid_image.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      spacing: 16,
      children: [
        Container(
          width: 150,
          height: 150,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 255, 0, 0),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const ComidImage()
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
                  ?.copyWith(color: const Color.fromARGB(255,255,0,0)),
            ),
          ],
        ),
      ],
    );
  }
}