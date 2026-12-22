import 'package:flutter_test/flutter_test.dart';
import 'package:golestan_ghadir/main.dart';

void main() {
  testWidgets('Golestan Ghadir app renders splash screen', (tester) async {
    await tester.pumpWidget(const GolestanGhadirApp());
    expect(find.text('گلستان غدیر'), findsOneWidget);
    expect(find.text('خدمت • همدلی • امید'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('اخبار مجموعه'), findsOneWidget);
  });
}
