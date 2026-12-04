import 'package:flutter_test/flutter_test.dart';
import 'package:nexa_home/app.dart';

void main() {
  testWidgets('NexaHome launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const NexaHomeApp());

    expect(find.text('Welcome to NexaHome'), findsOneWidget);
  });
}
