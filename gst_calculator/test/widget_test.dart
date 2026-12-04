import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gst_calculator/main.dart';

void configurePhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(393, 852);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('updates total automatically when price is entered', (tester) async {
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GstCalculatorApp());

    await tester.enterText(find.byKey(const Key('priceField')), '1000');
    await tester.pumpAndSettle();

    expect(find.text('₹1,180.00'), findsOneWidget);
    expect(find.text('₹180.00'), findsOneWidget);
  });

  testWidgets('custom GST percentage updates final price', (tester) async {
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GstCalculatorApp());

    await tester.enterText(find.byKey(const Key('priceField')), '1000');
    await tester.enterText(find.byKey(const Key('gstRateField')), '5');
    await tester.pumpAndSettle();

    expect(find.text('₹1,050.00'), findsOneWidget);
    expect(find.text('₹50.00'), findsOneWidget);
  });

  testWidgets('reset clears price and restores default rate', (tester) async {
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GstCalculatorApp());

    await tester.enterText(find.byKey(const Key('priceField')), '500');
    await tester.tap(find.byKey(const Key('resetButton')));
    await tester.pumpAndSettle();

    expect(find.text('₹0.00'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byKey(const Key('gstRateField'))).controller!.text,
      '18',
    );
  });
}
