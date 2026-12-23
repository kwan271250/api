import 'package:flutter_test/flutter_test.dart';

import 'package:api/main.dart';

void main() {
  testWidgets('shows attractions and opens a detail page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Attractions'), findsOneWidget);
    expect(find.text('Times Square'), findsOneWidget);

    await tester.tap(find.text('Times Square'));
    await tester.pumpAndSettle();

    expect(find.text('Detail'), findsOneWidget);
    expect(
      find.text(
        'Times Square has become a global landmark and a symbol of New York City.',
      ),
      findsOneWidget,
    );
  });
}
