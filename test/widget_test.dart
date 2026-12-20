import 'package:flutter_test/flutter_test.dart';
import 'package:katalog_kue/main.dart';

void main() {
  testWidgets('KueKuApp renders KatalogScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const KueKuApp());
    expect(find.text('KueKu Jambi'), findsOneWidget);
  });
}