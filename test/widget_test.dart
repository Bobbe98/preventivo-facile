import 'package:flutter_test/flutter_test.dart';
import 'package:preventivo_facile/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('calcolo totale con IVA', () {
    final quote = Quote(
      id: '1',
      client: 'Mario',
      title: 'Bagno',
      items: [QuoteItem(description: 'Lavoro', quantity: 2, price: 100)],
      vatRate: 22,
      createdAt: DateTime(2026),
    );
    expect(quote.subtotal, 200);
    expect(quote.total, 244);
  });

  testWidgets('schermata iniziale', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const PreventivoFacileApp());
    await tester.pumpAndSettle();
    expect(find.text('Preventivo Facile'), findsOneWidget);
    expect(find.text('Nuovo preventivo'), findsOneWidget);
  });
}
