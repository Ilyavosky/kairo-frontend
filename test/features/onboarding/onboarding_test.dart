import 'package:flutter_test/flutter_test.dart';
import 'package:kairo/core/widgets/kairo_bottom_nav.dart';

import '../../helpers/pump_signed_in_app.dart';

void main() {
  testWidgets('la primera vez muestra la guía y al terminar abre Inicio', (
    tester,
  ) async {
    await pumpSignedInApp(tester, onboardingSeen: false);

    expect(find.text('Bienvenido a Kairo'), findsOneWidget);

    for (var i = 0; i < 5; i++) {
      await tester.tap(find.text('Siguiente'));
      await tester.pumpAndSettle();
    }
    expect(find.text('Más'), findsOneWidget);

    await tester.tap(find.text('Empezar'));
    await tester.pumpAndSettle();

    expect(find.text('Bienvenido a Kairo'), findsNothing);
    expect(find.byType(KairoBottomNav), findsOneWidget);
  });

  testWidgets('Omitir cierra la guía', (tester) async {
    await pumpSignedInApp(tester, onboardingSeen: false);

    await tester.tap(find.text('Omitir'));
    await tester.pumpAndSettle();

    expect(find.text('Bienvenido a Kairo'), findsNothing);
  });
}
