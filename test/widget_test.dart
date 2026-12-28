import 'package:flutter_test/flutter_test.dart';
import 'package:streamflix/main.dart';

void main() {
  testWidgets('StreamFlix app should render', (WidgetTester tester) async {
    await tester.pumpWidget(const StreamFlixApp());
    expect(find.byType(StreamFlixApp), findsOneWidget);
  });
}
