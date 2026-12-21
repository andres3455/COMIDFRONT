import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/account_mode.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AccountModeController.instance,
      builder: (context, _) {
        final seller = AccountModeController.instance.isSeller;
        final routes = [seller ? '/vendedor' : '/feed', '/perfil'];

        return NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: (i) {
            if (i != currentIndex) context.go(routes[i]);
          },
          destinations: [
            NavigationDestination(
              icon: Icon(seller
                  ? Icons.storefront_outlined
                  : Icons.explore_outlined),
              selectedIcon: Icon(seller
                  ? Icons.storefront_rounded
                  : Icons.explore_rounded),
              label: seller ? 'Mi negocio' : 'Explorar',
            ),
            const NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Perfil',
            ),
          ],
        );
      },
    );
  }
}