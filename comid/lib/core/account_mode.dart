import 'package:flutter/foundation.dart';

enum AccountMode { buyer, seller }

/// Modo actual de la cuenta. Por ahora vive en memoria; más adelante
/// se llena con lo que responda el backend.
class AccountModeController extends ChangeNotifier {
  AccountModeController._();
  static final instance = AccountModeController._();

  AccountMode _mode = AccountMode.buyer;

  AccountMode get mode => _mode;
  bool get isSeller => _mode == AccountMode.seller;

  void setMode(AccountMode mode) {
    if (mode == _mode) return;
    _mode = mode;
    notifyListeners();
  }

  void reset() => setMode(AccountMode.buyer);
}