import 'dart:ui' as ui;

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/account_mode.dart';
import '../../../core/api_client.dart';
import '../../../core/supabase_client.dart';

class AuthRepository {
  AuthRepository({ApiClient? api}) : _api = api ?? ApiClient();

  final ApiClient _api;

  bool get hasSession => supabase.auth.currentSession != null;

  Future<void> signIn({required String email, required String password}) async {
    try {
      await supabase.auth.signInWithPassword(email: email, password: password);
    } on AuthException catch (e) {
      throw ApiException(_translate(e.message));
    }
  }

  /// Comprueba la contraseña de la cuenta actual sin cerrar la sesión.
  Future<bool> verifyPassword(String password) async {
    final email = supabase.auth.currentUser?.email;
    if (email == null) return false;
    try {
      await supabase.auth.signInWithPassword(email: email, password: password);
      return true;
    } on AuthException {
      return false;
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? phone,
  }) async {
    try {
      // Si un intento anterior dejó una sesión de otro correo, se descarta.
      final current = supabase.auth.currentUser;
      if (current != null &&
          current.email?.toLowerCase() != email.toLowerCase()) {
        await supabase.auth.signOut();
      }

      // Si ya hay sesión de este mismo correo (el perfil falló antes),
      // se reintenta solo el perfil sin repetir el signUp.
      if (supabase.auth.currentSession == null) {
        final res = await supabase.auth.signUp(
          email: email,
          password: password,
        );
        if (res.session == null) {
          throw ApiException(
            'Revisa tu correo para confirmar la cuenta antes de iniciar sesión',
          );
        }
      }
    } on AuthException catch (e) {
      throw ApiException(_translate(e.message));
    }

    await _api.post('/api/v1/users/me/profile', {
      'firstName': firstName.trim(),
      'lastName': lastName.trim(),
      'phone': phone?.trim() ?? '',
      'language': ui.PlatformDispatcher.instance.locale.languageCode,
    });
  }

  Future<void> signOut() async {
    AccountModeController.instance.reset();
    await supabase.auth.signOut();
  }

  String _translate(String message) {
    final m = message.toLowerCase();
    if (m.contains('invalid login credentials')) {
      return 'Correo o contraseña incorrectos';
    }
    if (m.contains('already registered') ||
        m.contains('already been registered')) {
      return 'Ya existe una cuenta con ese correo';
    }
    if (m.contains('password') && m.contains('characters')) {
      return 'La contraseña es demasiado corta';
    }
    if (m.contains('rate limit')) {
      return 'Demasiados intentos, espera un momento';
    }
    if (m.contains('email') && m.contains('invalid')) {
      return 'El correo electrónico no es válido';
    }
    return message;
  }
}
