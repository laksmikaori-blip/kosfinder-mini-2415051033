import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('shows six kos cards with their details', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const KosFinderApp());

    expect(find.byType(Card), findsNWidgets(6));
    expect(find.text('KosFinder Mini'), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Sleman, Yogyakarta'), findsOneWidget);
    expect(find.text('Rp 750000 / bulan'), findsOneWidget);
    expect(find.text('Paviliun Asri'), findsOneWidget);
  });
}
