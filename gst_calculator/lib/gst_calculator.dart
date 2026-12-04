class GstBreakdown {
  const GstBreakdown({
    required this.basePaise,
    required this.ratePercent,
    required this.gstPaise,
  });

  final int basePaise;
  final double ratePercent;
  final int gstPaise;

  int get totalPaise => basePaise + gstPaise;

  static GstBreakdown? tryCalculate({
    required String priceText,
    required String rateText,
  }) {
    final normalizedPrice = priceText.trim();
    final normalizedRate = rateText.trim();

    if (normalizedPrice.isEmpty || normalizedRate.isEmpty) return null;

    final price = double.tryParse(normalizedPrice);
    final rate = double.tryParse(normalizedRate);

    if (price == null ||
        rate == null ||
        !price.isFinite ||
        !rate.isFinite ||
        price < 0 ||
        rate < 0 ||
        rate > 1000 ||
        price > 999999999999.99) {
      return null;
    }

    // Convert the entered amount to paise first. GST is then rounded to
    // the nearest paisa, avoiding fractions of a paisa in the final total.
    final basePaise = (price * 100).round();
    final gstPaise = (basePaise * rate / 100).round();

    return GstBreakdown(
      basePaise: basePaise,
      ratePercent: rate,
      gstPaise: gstPaise,
    );
  }
}

String formatIndianPaise(int paise) {
  final isNegative = paise < 0;
  final absolute = paise.abs();
  final rupees = (absolute ~/ 100).toString();
  final fraction = (absolute % 100).toString().padLeft(2, '0');

  String grouped;
  if (rupees.length <= 3) {
    grouped = rupees;
  } else {
    final lastThree = rupees.substring(rupees.length - 3);
    var leading = rupees.substring(0, rupees.length - 3);
    final groups = <String>[];
    while (leading.length > 2) {
      groups.insert(0, leading.substring(leading.length - 2));
      leading = leading.substring(0, leading.length - 2);
    }
    if (leading.isNotEmpty) groups.insert(0, leading);
    grouped = '${groups.join(',')},$lastThree';
  }

  return '${isNegative ? '-' : ''}₹$grouped.$fraction';
}
