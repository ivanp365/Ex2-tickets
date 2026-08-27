// Test de humo: verifica que la app arranca y muestra el menú principal.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:clasificaton/main.dart';

void main() {
  testWidgets('La app arranca y muestra el botón JUGAR', (WidgetTester tester) async {
    await tester.pumpWidget(const ClasificatonApp());
    await tester.pump();

    expect(find.text('▶ JUGAR'), findsOneWidget);
  });
}
