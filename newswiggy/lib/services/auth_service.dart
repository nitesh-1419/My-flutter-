import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user_session.dart';
import 'storage_service.dart';

final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref.read(storageServiceProvider));
});

class AuthService {
  AuthService(this._storageService);

  static const _sessionKey = 'instamart_session';

  final StorageService _storageService;

  bool isValidIdentifier(String value) {
    final trimmed = value.trim();
    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    final phonePattern = RegExp(r'^\d{10}$');
    return emailPattern.hasMatch(trimmed) || phonePattern.hasMatch(trimmed);
  }

  bool isValidOtp(String value) {
    final otpPattern = RegExp(r'^\d{4,6}$');
    return otpPattern.hasMatch(value.trim());
  }

  Future<void> sendOtp(String identifier) async {
    if (!isValidIdentifier(identifier)) {
      throw const FormatException('Enter a valid phone number or email.');
    }

    await Future<void>.delayed(const Duration(milliseconds: 1300));
  }

  Future<UserSession> verifyOtp({
    required String identifier,
    required String otp,
  }) async {
    if (!isValidOtp(otp)) {
      throw const FormatException('Enter any 4 to 6 digit OTP.');
    }

    await Future<void>.delayed(const Duration(milliseconds: 1700));
    final session = UserSession(
      identifier: identifier.trim(),
      createdAt: DateTime.now(),
    );
    await _storageService.writeString(_sessionKey, session.toJsonString());
    return session;
  }

  Future<UserSession?> restoreSession() async {
    final raw = await _storageService.readString(_sessionKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }

    try {
      return UserSession.fromJsonString(raw);
    } catch (_) {
      await _storageService.remove(_sessionKey);
      return null;
    }
  }

  Future<void> logout() async {
    await _storageService.remove(_sessionKey);
  }
}
