import 'package:kairo/features/onboarding/data/onboarding_storage.dart';

class MemoryOnboardingStorage implements OnboardingStorage {
  MemoryOnboardingStorage({this.seen = false});

  bool seen;

  @override
  Future<bool> readSeen() async => seen;

  @override
  Future<void> saveSeen() async {
    seen = true;
  }
}
