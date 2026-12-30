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
    expect(find.text('Rp 750.000 / bulan'), findsOneWidget);
    expect(find.text('Paviliun Asri'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(5));

    await tester.tap(find.byIcon(Icons.favorite).first);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsNothing);
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(6));

    await tester.enterText(find.byType(TextField), 'kOs MeLaTi');
    await tester.pump();
    expect(find.byType(Card), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Paviliun Asri'), findsNothing);

    await tester.enterText(find.byType(TextField), 'tidak ada');
    await tester.pump();
    expect(find.byType(Card), findsNothing);
    expect(find.text('Kos tidak ditemukan.'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus pencarian'));
    await tester.pump();
    expect(find.byType(Card), findsNWidgets(6));
    expect(find.text('Kos tidak ditemukan.'), findsNothing);
    expect(find.text('tidak ada'), findsNothing);
  });
}
