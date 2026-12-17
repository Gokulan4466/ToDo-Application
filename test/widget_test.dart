import 'package:flutter_test/flutter_test.dart';
import 'package:ui_development_navigation_todo/main.dart';

void main() {
  testWidgets('app shows task home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());
    expect(find.text('My Tasks'), findsOneWidget);
    expect(find.text('Your tasks'), findsOneWidget);
    expect(find.text('Add task'), findsOneWidget);
  });
}
