import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kairo/features/onboarding/data/onboarding_storage.dart';

class OnboardingController extends AsyncNotifier<bool> {
  @override
  FutureOr<bool> build() => ref.read(onboardingStorageProvider).readSeen();

  Future<void> markSeen() async {
    await ref.read(onboardingStorageProvider).saveSeen();
    if (ref.mounted) {
      state = const AsyncData(true);
    }
  }
}

final onboardingSeenProvider =
    AsyncNotifierProvider<OnboardingController, bool>(OnboardingController.new);
