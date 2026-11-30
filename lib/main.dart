import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:kairo/app/kairo_app.dart';
import 'package:kairo/core/storage/session_epoch.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Intl.defaultLocale = 'es_MX';
  await initializeDateFormatting('es_MX');
  runApp(const _FreshSessionRoot());
}

class _FreshSessionRoot extends StatelessWidget {
  const _FreshSessionRoot();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: sessionEpoch,
      builder: (context, epoch, _) => ProviderScope(
        key: ValueKey(epoch),
        retry: (retryCount, error) => null,
        child: const KairoApp(),
      ),
    );
  }
}
