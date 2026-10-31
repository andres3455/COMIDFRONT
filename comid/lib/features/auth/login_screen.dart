import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import 'widgets/auth_header.dart';
import 'widgets/login_form.dart';
import 'widgets/or_divider.dart';
import 'widgets/social_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  spacing: 32,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AuthHeader(),

                    Column(
                      spacing: 16,
                      children: [
                        SocialButton(
                          label: 'Continuar con Google',
                          icon: const FaIcon(FontAwesomeIcons.google, size: 18),
                          onPressed: () {},
                        ),
                        SocialButton(
                          label: 'Continuar con Apple',
                          icon: const FaIcon(FontAwesomeIcons.apple, size: 20),
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          borderColor: Colors.black,
                          onPressed: () {},
                        ),
                      ],
                    ),

                    const OrDivider(),

                    LoginForm(
                      onSubmit: (email, password) => context.go('/feed'),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '¿No tienes una cuenta?',
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                        TextButton(
                          onPressed: () => context.go('/registro'),
                          child: const Text('Regístrate'),
                        ),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        'Al continuar, aceptas nuestros Términos de Servicio y Política de Privacidad.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelSmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}