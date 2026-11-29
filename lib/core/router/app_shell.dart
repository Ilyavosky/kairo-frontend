import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kairo/core/router/app_section.dart';
import 'package:kairo/core/widgets/kairo_bottom_nav.dart';
import 'package:kairo/features/capture/presentation/widgets/shared_text_gate.dart';
import 'package:kairo/features/onboarding/presentation/onboarding_controller.dart';
import 'package:kairo/features/onboarding/presentation/onboarding_screen.dart';

class AppShell extends ConsumerWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _onSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seen = ref.watch(onboardingSeenProvider);
    if (seen.isLoading && !seen.hasValue) {
      return const Scaffold();
    }
    if (seen.value == false) {
      return OnboardingScreen(
        onFinish: () => ref.read(onboardingSeenProvider.notifier).markSeen(),
      );
    }
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SharedTextGate(child: navigationShell),
      ),
      bottomNavigationBar: KairoBottomNav(
        items: [
          for (final section in AppSection.values)
            KairoNavItem(label: section.label, icon: section.icon),
        ],
        currentIndex: navigationShell.currentIndex,
        onSelected: _onSelected,
      ),
    );
  }
}
