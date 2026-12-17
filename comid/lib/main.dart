import 'package:material_ui/material_ui.dart';

import 'router/app_router.dart';
import 'theme/app_theme.dart';
import 'core/env.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  assert(
    Env.supabaseUrl.isNotEmpty && Env.supabaseAnonKey.isNotEmpty,
    'Faltan SUPABASE_URL / SUPABASE_ANON_KEY. '
    'Ejecuta con --dart-define-from-file=env.json',
  );

  debugPrint(
    'KEY len=${Env.supabaseAnonKey.length} '
    'inicio=${Env.supabaseAnonKey.isEmpty ? "(vacía)" : Env.supabaseAnonKey.substring(0, 8)}',
  );

  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabaseAnonKey,
  );

  runApp(const ComidApp());
}

class ComidApp extends StatelessWidget {
  const ComidApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'COMID',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}
