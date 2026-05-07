import 'package:flutter_test/flutter_test.dart';
import 'package:jokenpoh/main.dart';

void main() {
  testWidgets('mostra o placar inicial e as opcoes do jogo', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Escolha a sua jogada'), findsOneWidget);
    expect(find.text('Zerar placar'), findsOneWidget);
    expect(find.text('Voce'), findsOneWidget);
    expect(find.text('APP'), findsOneWidget);
    expect(find.text('Empates'), findsOneWidget);
    expect(find.text('0'), findsNWidgets(3));
  });
}
