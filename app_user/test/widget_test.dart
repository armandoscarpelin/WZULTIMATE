// test/widget_test.dart
//
// Smoke test básico para garantir que o App monta sem lançar exceções.

import 'package:flutter_test/flutter_test.dart';
import 'package:wizmoney/src/app.dart';
import 'package:wizmoney/src/app_controller.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(
      App(
        controller: AppController(),
      ),
    );

    // O próprio widget raiz foi montado
    expect(find.byType(App), findsOneWidget);

    // Não houve exceções durante o primeiro frame
    expect(tester.takeException(), isNull);
  });
}
