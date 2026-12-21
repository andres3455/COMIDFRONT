import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../auth/data/auth_repository.dart';

/// Devuelve true si la contraseña fue correcta.
Future<bool?> showSellerPasswordDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const _SellerPasswordDialog(),
  );
}

class _SellerPasswordDialog extends StatefulWidget {
  const _SellerPasswordDialog();

  @override
  State<_SellerPasswordDialog> createState() => _SellerPasswordDialogState();
}

class _SellerPasswordDialogState extends State<_SellerPasswordDialog> {
  final _ctrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    if (_loading) return;
    if (_ctrl.text.isEmpty) {
      setState(() => _error = 'Ingresa tu contraseña');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    final ok = await AuthRepository().verifyPassword(_ctrl.text);
    if (!mounted) return;

    if (ok) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _loading = false;
        _error = 'Contraseña incorrecta';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AlertDialog(
      icon: Icon(Icons.storefront_rounded, color: scheme.primary, size: 32),
      title: const Text('Conviértete en vendedor'),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Text(
              'Confirma tu contraseña para continuar. Como vendedor solo '
              'podrás publicar y gestionar tus alimentos; para volver a '
              'explorar tendrás que cambiar a modo comprador.',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
            TextField(
              controller: _ctrl,
              obscureText: _obscure,
              autofocus: true,
              enabled: !_loading,
              onSubmitted: (_) => _confirm(),
              decoration: InputDecoration(
                labelText: 'Contraseña',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                errorText: _error,
                suffixIcon: IconButton(
                  icon: Icon(_obscure
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _loading ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        // minimumSize propio: el tema de FilledButton pide ancho infinito
        // y dentro de un diálogo da error de layout.
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
          onPressed: _loading ? null : _confirm,
          child: _loading
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Continuar'),
        ),
      ],
    );
  }
}