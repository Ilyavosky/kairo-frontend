import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kairo/core/storage/session_controller.dart';
import 'package:kairo/core/storage/session_epoch.dart';
import 'package:kairo/core/storage/token_storage.dart';

import '../../helpers/memory_token_storage.dart';

void main() {
  test(
    'iniciar y cerrar sesión cambia la época para reiniciar el estado',
    () async {
      final container = ProviderContainer(
        overrides: [
          tokenStorageProvider.overrideWithValue(MemoryTokenStorage()),
        ],
      );
      addTearDown(container.dispose);
      await container.read(sessionControllerProvider.future);
      final start = sessionEpoch.value;

      await container.read(sessionControllerProvider.notifier).signIn('t');
      expect(sessionEpoch.value, start + 1);

      await container.read(sessionControllerProvider.notifier).signOut();
      expect(sessionEpoch.value, start + 2);
    },
  );
}
