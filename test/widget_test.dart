import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/main.dart';

void main() {
  Future<void> launch(WidgetTester tester, double width) async {
    await tester.binding.setSurfaceSize(Size(width, 860));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
  }

  testWidgets('desktop shows hero and switches theme', (tester) async {
    await launch(tester, 1280);
    expect(find.text('Explore projects'), findsOneWidget);
    expect(Theme.of(tester.element(find.byType(Scaffold).first)).brightness,
        Brightness.dark);
    await tester.tap(find.byKey(const Key('theme-toggle')));
    await tester.pumpAndSettle();
    expect(Theme.of(tester.element(find.byType(Scaffold).first)).brightness,
        Brightness.light);
    expect(tester.takeException(), isNull);
  });

  testWidgets('narrow layout switches to Vietnamese without overflow',
      (tester) async {
    await launch(tester, 360);
    await tester.tap(find.byKey(const Key('language-toggle')));
    await tester.pumpAndSettle();
    expect(find.text('Xem dự án'), findsOneWidget);
    expect(find.text('Điều hướng'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('project navigation, filter and detail modal work',
      (tester) async {
    await launch(tester, 1280);
    await tester.tap(find.byKey(const Key('hero-work')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('filter-Backend')));
    await tester.pumpAndSettle();
    expect(find.text('Multi-tenant CRM'), findsOneWidget);
    expect(find.text('Salon & spa POS'), findsNothing);
    final action = find.text('View project').first;
    await tester.ensureVisible(action);
    await tester.pumpAndSettle();
    await tester.tap(action);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.textContaining('row-level security'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });
}
