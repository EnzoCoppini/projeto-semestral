// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:estoque_app/controllers/app_controllers.dart';
import 'package:estoque_app/main.dart';

void main() {
  testWidgets('Tela de login carrega corretamente', (WidgetTester tester) async {
    await tester.pumpWidget(EstoqueApp(controllers: AppControllers()));

    expect(find.text('Controle de Estoque'), findsOneWidget);
  });
}
