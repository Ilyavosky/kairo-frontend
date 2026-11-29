import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class OnboardingStorage {
  const OnboardingStorage(this._storage);

  static const _seenKey = 'onboarding_seen';

  final FlutterSecureStorage _storage;

  Future<bool> readSeen() async {
    try {
      return await _storage.read(key: _seenKey) == 'true';
    } on Object {
      return true;
    }
  }

  Future<void> saveSeen() async {
    try {
      await _storage.write(key: _seenKey, value: 'true');
    } on Object {
      return;
    }
  }
}

final onboardingStorageProvider = Provider<OnboardingStorage>(
  (ref) => const OnboardingStorage(FlutterSecureStorage()),
);
