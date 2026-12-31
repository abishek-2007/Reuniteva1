import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reuniteva/main.dart';

void main() {
  testWidgets('Reuniteva renders home screen and navigates across tabs',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ReunitevaApp());

    expect(find.text('Reuniteva'), findsOneWidget);
    expect(find.text('Reconnect what matters.'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Reports'), findsOneWidget);

    await tester.tap(find.text('Report').last);
    await tester.pumpAndSettle();
    expect(find.text('Report an Item'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Dark Mode'), findsOneWidget);
  });

  testWidgets('Reuniteva switches to NavigationRail on tablet width',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ReunitevaApp());

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}
