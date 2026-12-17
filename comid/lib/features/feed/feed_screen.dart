import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/app_bottom_nav.dart';
import 'widgets/category_chips.dart';
import 'widgets/empty_nearby.dart';
import 'widgets/feed_header.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  int _category = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        bottomNavigationBar: const AppBottomNav(currentIndex: 0),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const FeedHeader(),
                  const Divider(height: 1),
                  Expanded(
                    child: CustomScrollView(
                      slivers: [
                        SliverPadding(
                          padding: const EdgeInsets.all(24),
                          sliver: SliverList.list(
                            children: [
                              Text(
                                'Categorías',
                                style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 16),
                              CategoryChips(
                                selectedIndex: _category,
                                onSelected: (i) =>
                                    setState(() => _category = i),
                              ),
                              const SizedBox(height: 24),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Cerca de ti',
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                            fontWeight: FontWeight.bold),
                                  ),
                                  Row(
                                    spacing: 4,
                                    children: [
                                      Icon(Icons.near_me_rounded,
                                          size: 14, color: scheme.primary),
                                      Text(
                                        'Dentro de 5km',
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(color: scheme.primary),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SliverFillRemaining(
                          hasScrollBody: false,
                          child: EmptyNearby(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}