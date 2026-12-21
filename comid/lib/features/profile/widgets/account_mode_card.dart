import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/account_mode.dart';
import 'seller_password_dialog.dart';

class AccountModeCard extends StatelessWidget {
  const AccountModeCard({super.key});

  Future<void> _becomeSeller(BuildContext context) async {
    final ok = await showSellerPasswordDialog(context);
    if (ok == true && context.mounted) {
      AccountModeController.instance.setMode(AccountMode.seller);
      context.go('/vendedor');
    }
  }

  Future<void> _becomeBuyer(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('¿Cambiar a modo comprador?'),
        content: const Text(
          'Dejarás de ver tu panel de vendedor y podrás explorar '
          'los establecimientos cerca de ti.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Cambiar'),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      AccountModeController.instance.setMode(AccountMode.buyer);
      context.go('/feed');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: AccountModeController.instance,
      builder: (context, _) {
        final seller = AccountModeController.instance.isSeller;

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: scheme.primary.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.primary.withValues(alpha: 0.25)),
          ),
          child: Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                spacing: 16,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      seller
                          ? Icons.storefront_rounded
                          : Icons.shopping_bag_outlined,
                      color: scheme.onPrimary,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4,
                      children: [
                        Text(
                          seller ? 'Modo vendedor' : 'Modo comprador',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          seller
                              ? 'Publica y gestiona tus alimentos. Para '
                                  'explorar, cambia a modo comprador.'
                              : 'Explora y descubre comida cerca de ti.',
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              seller
                  ? OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      icon: const Icon(Icons.swap_horiz_rounded),
                      label: const Text('Cambiar a comprador'),
                      onPressed: () => _becomeBuyer(context),
                    )
                  : FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      icon: const Icon(Icons.storefront_rounded),
                      label: const Text('Convertirme en vendedor'),
                      onPressed: () => _becomeSeller(context),
                    ),
            ],
          ),
        );
      },
    );
  }
}