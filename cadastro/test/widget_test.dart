import 'package:flutter_test/flutter_test.dart';

import 'package:cadastro/main.dart';

void main() {
  testWidgets('exibe a tela de cadastro', (WidgetTester tester) async {
    await tester.pumpWidget(const CadastroApp());

    expect(find.text('Cadastro de Usuário'), findsOneWidget);
    expect(find.text('Preencha os campos abaixo'), findsOneWidget);
    expect(find.text('Cadastrar'), findsOneWidget);
  });
}
