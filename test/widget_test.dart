import 'package:flutter_test/flutter_test.dart';
import 'package:uni_exam_flutter/app/uni_exam_app.dart';

void main() {
  testWidgets('UNI Exam launches on the login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const UniExamApp());

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
