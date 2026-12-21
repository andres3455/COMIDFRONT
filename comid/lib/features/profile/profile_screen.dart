import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'widgets/account_mode_card.dart';
import '../../shared/widgets/app_bottom_nav.dart';
import '../auth/data/auth_repository.dart';
import 'widgets/profile_summary.dart';
import 'widgets/setting_section.dart';
import 'widgets/stats_row.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _signOut(BuildContext context) async {
    await AuthRepository().signOut();
    if (context.mounted) context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Encabezado
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_rounded),
                        onPressed: () => context.go('/feed'),
                      ),
                      Text(
                        'Perfil y Ajustes',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.edit_note_rounded,
                          color: scheme.primary,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),

                // Contenido
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      spacing: 24,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const ProfileSummary(),
                        const StatsRow(),
                        const AccountModeCard(),
                        const SettingsSection(
                          title: 'Cuenta',
                          items: [
                            SettingsItem(
                              icon: Icons.person_outline_rounded,
                              label: 'Información personal',
                            ),
                            SettingsItem(
                              icon: Icons.notifications_none_rounded,
                              label: 'Notificaciones',
                            ),
                            SettingsItem(
                              icon: Icons.favorite_border_rounded,
                              label: 'Publicaciones guardadas',
                            ),
                            SettingsItem(
                              icon: Icons.security_rounded,
                              label: 'Seguridad',
                            ),
                          ],
                        ),
                        const SettingsSection(
                          title: 'Preferencias',
                          items: [
                            SettingsItem(
                              icon: Icons.language_rounded,
                              label: 'Idioma',
                              value: 'Español',
                            ),
                            SettingsItem(
                              icon: Icons.dark_mode_rounded,
                              label: 'Tema',
                              value: 'Claro',
                            ),
                          ],
                        ),
                        const SettingsSection(
                          title: 'Soporte',
                          items: [
                            SettingsItem(
                              icon: Icons.help_outline_rounded,
                              label: 'Centro de ayuda',
                            ),
                            SettingsItem(
                              icon: Icons.description_rounded,
                              label: 'Términos y privacidad',
                            ),
                          ],
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(52),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.logout_rounded),
                          label: const Text('Cerrar sesión'),
                          onPressed: () => _signOut(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}