import 'package:flutter_test/flutter_test.dart';
import 'package:watchworld/main.dart';

void main() {
  testWidgets('WatchWorld ana sayfa testi', (tester) async {
    // Uygulamayı başlatır
    await tester.pumpWidget(const WatchWorldApp());

    // Ana sayfa başlığını kontrol eder
    expect(find.text('WatchWorld'), findsOneWidget);
  });
}