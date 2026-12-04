import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_personal/main.dart';

void configurePhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(393, 852);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('renders the glass home screen and app tiles', (tester) async {
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GlassApp());

    expect(find.text('Good evening'), findsOneWidget);
    expect(find.text('Favourites'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);
    expect(find.text('Camera'), findsOneWidget);
  });

  testWidgets('focus mood control toggles its label', (tester) async {
    configurePhoneViewport(tester);
    await tester.pumpWidget(const GlassApp());
    await tester.tap(find.byTooltip('Toggle focus mood'));
    await tester.pumpAndSettle();
    expect(find.text('Focus mood on'), findsOneWidget);
  });
}
