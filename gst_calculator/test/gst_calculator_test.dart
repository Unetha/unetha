import 'package:flutter_test/flutter_test.dart';
import 'package:gst_calculator/gst_calculator.dart';

void main() {
  group('GstBreakdown', () {
    test('calculates 18 percent GST on 1000', () {
      final result = GstBreakdown.tryCalculate(
        priceText: '1000',
        rateText: '18',
      );

      expect(result, isNotNull);
      expect(result!.basePaise, 100000);
      expect(result.gstPaise, 18000);
      expect(result.totalPaise, 118000);
    });

    test('uses a custom rate and calculates immediately', () {
      final result = GstBreakdown.tryCalculate(
        priceText: '999.99',
        rateText: '5',
      );

      expect(result, isNotNull);
      expect(result!.gstPaise, 5000);
      expect(result.totalPaise, 104999);
    });

    test('rounds GST to the nearest paisa', () {
      final result = GstBreakdown.tryCalculate(
        priceText: '0.05',
        rateText: '18',
      );

      expect(result, isNotNull);
      expect(result!.gstPaise, 1);
      expect(result.totalPaise, 6);
    });

    test('supports zero GST', () {
      final result = GstBreakdown.tryCalculate(
        priceText: '250',
        rateText: '0',
      );

      expect(result, isNotNull);
      expect(result!.gstPaise, 0);
      expect(result.totalPaise, 25000);
    });

    test('rejects invalid and negative values', () {
      expect(
        GstBreakdown.tryCalculate(priceText: '', rateText: '18'),
        isNull,
      );
      expect(
        GstBreakdown.tryCalculate(priceText: '-10', rateText: '18'),
        isNull,
      );
      expect(
        GstBreakdown.tryCalculate(priceText: '100', rateText: '-2'),
        isNull,
      );
      expect(
        GstBreakdown.tryCalculate(priceText: 'abc', rateText: '18'),
        isNull,
      );
    });
  });

  test('formats Indian comma grouping and paise', () {
    expect(formatIndianPaise(118000), '₹1,180.00');
    expect(formatIndianPaise(123456789), '₹12,34,567.89');
    expect(formatIndianPaise(0), '₹0.00');
  });
}
