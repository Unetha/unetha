import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'gst_calculator.dart';

void main() => runApp(const GstCalculatorApp());

class GstCalculatorApp extends StatelessWidget {
  const GstCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GST Calculator',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF315EAE),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F6FC),
        fontFamily: 'Roboto',
      ),
      home: const GstCalculatorPage(),
    );
  }
}

class GstCalculatorPage extends StatefulWidget {
  const GstCalculatorPage({super.key});

  @override
  State<GstCalculatorPage> createState() => _GstCalculatorPageState();
}

class _GstCalculatorPageState extends State<GstCalculatorPage> {
  final _priceController = TextEditingController();
  final _rateController = TextEditingController(text: '18');

  GstBreakdown? get _result => GstBreakdown.tryCalculate(
        priceText: _priceController.text,
        rateText: _rateController.text,
      );

  @override
  void dispose() {
    _priceController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  void _reset() {
    setState(() {
      _priceController.clear();
      _rateController.text = '18';
    });
  }

  Future<void> _copyTotal() async {
    final result = _result;
    if (result == null) return;

    await Clipboard.setData(
      ClipboardData(text: formatIndianPaise(result.totalPaise)),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Total copied'),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF7F9FE), Color(0xFFEAF0FA)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 26, 22, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: const Color(0xFF315EAE),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.calculate_rounded,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'GST Calculator',
                                style: TextStyle(
                                  color: Color(0xFF17243A),
                                  fontSize: 23,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.6,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                'Calculate tax instantly',
                                style: TextStyle(
                                  color: Color(0xFF68758A),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          key: const Key('resetButton'),
                          tooltip: 'Reset',
                          onPressed: _reset,
                          icon: const Icon(Icons.refresh_rounded),
                          color: const Color(0xFF52627A),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    _SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _FieldLabel(
                            title: 'Price before GST',
                            subtitle: 'Enter the original amount',
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            key: const Key('priceField'),
                            controller: _priceController,
                            onChanged: (_) => setState(() {}),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              TextInputFormatter.withFunction((oldValue, newValue) {
                                final valid = RegExp(r'^\d*\.?\d{0,3}$')
                                    .hasMatch(newValue.text);
                                return valid ? newValue : oldValue;
                              }),
                            ],
                            style: const TextStyle(
                              color: Color(0xFF17243A),
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              prefixText: '₹  ',
                              prefixStyle: const TextStyle(
                                color: Color(0xFF52627A),
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                              hintText: '0.00',
                              hintStyle: const TextStyle(
                                color: Color(0xFFADB7C6),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF5F7FB),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 18,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          const _FieldLabel(
                            title: 'GST percentage',
                            subtitle: 'Enter any GST rate',
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            key: const Key('gstRateField'),
                            controller: _rateController,
                            onChanged: (_) => setState(() {}),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              TextInputFormatter.withFunction((oldValue, newValue) {
                                final valid = RegExp(r'^\d*\.?\d{0,3}
                            ],
                            style: const TextStyle(
                              color: Color(0xFF17243A),
                              fontSize: 21,
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              hintText: '18',
                              suffixText: '%',
                              suffixStyle: const TextStyle(
                                color: Color(0xFF52627A),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF5F7FB),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 17,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _TotalCard(result: result),
                    const SizedBox(height: 16),
                    if (result != null)
                      SizedBox(
                        height: 54,
                        child: FilledButton.icon(
                          key: const Key('copyTotalButton'),
                          onPressed: _copyTotal,
                          icon: const Icon(Icons.copy_rounded, size: 18),
                          label: const Text(
                            'Copy total amount',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF315EAE),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 22),
                    const Text(
                      'GST is calculated on the entered price and rounded to the nearest paisa.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF7D899A),
                        fontSize: 11.5,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE7ECF4)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D203C68),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF24344D),
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF8994A5),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({required this.result});

  final GstBreakdown? result;

  @override
  Widget build(BuildContext context) {
    final total = result == null
        ? '₹0.00'
        : formatIndianPaise(result!.totalPaise);

    return Container(
      padding: const EdgeInsets.fromLTRB(21, 21, 21, 19),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF234D91), Color(0xFF172C50)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x29234D91),
            blurRadius: 22,
            offset: Offset(0, 11),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TOTAL PRICE WITH GST',
            style: TextStyle(
              color: Color(0xFFCFDDF5),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            total,
            key: const Key('totalValue'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 35,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.1,
            ),
          ),
          const SizedBox(height: 20),
          Container(height: 1, color: Colors.white.withValues(alpha: 0.18)),
          const SizedBox(height: 15),
          _BreakdownRow(
            label: 'Price before GST',
            value: result == null
                ? '—'
                : formatIndianPaise(result!.basePaise),
          ),
          const SizedBox(height: 11),
          _BreakdownRow(
            label: 'GST (${result?.ratePercent ?? 18}%)',
            value: result == null
                ? '—'
                : formatIndianPaise(result!.gstPaise),
          ),
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Color(0xFFD0DAE9), fontSize: 13),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
)
                                    .hasMatch(newValue.text);
                                return valid ? newValue : oldValue;
                              }),
                            ],
                            style: const TextStyle(
                              color: Color(0xFF17243A),
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              prefixText: '₹  ',
                              prefixStyle: const TextStyle(
                                color: Color(0xFF52627A),
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                              hintText: '0.00',
                              hintStyle: const TextStyle(
                                color: Color(0xFFADB7C6),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF5F7FB),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 18,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          const _FieldLabel(
                            title: 'GST percentage',
                            subtitle: 'Enter any GST rate',
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            key: const Key('gstRateField'),
                            controller: _rateController,
                            onChanged: (_) => setState(() {}),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,3}'),
                              ),
                            ],
                            style: const TextStyle(
                              color: Color(0xFF17243A),
                              fontSize: 21,
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              hintText: '18',
                              suffixText: '%',
                              suffixStyle: const TextStyle(
                                color: Color(0xFF52627A),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF5F7FB),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 17,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _TotalCard(result: result),
                    const SizedBox(height: 16),
                    if (result != null)
                      SizedBox(
                        height: 54,
                        child: FilledButton.icon(
                          key: const Key('copyTotalButton'),
                          onPressed: _copyTotal,
                          icon: const Icon(Icons.copy_rounded, size: 18),
                          label: const Text(
                            'Copy total amount',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF315EAE),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 22),
                    const Text(
                      'GST is calculated on the entered price and rounded to the nearest paisa.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF7D899A),
                        fontSize: 11.5,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE7ECF4)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D203C68),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF24344D),
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF8994A5),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({required this.result});

  final GstBreakdown? result;

  @override
  Widget build(BuildContext context) {
    final total = result == null
        ? '₹0.00'
        : formatIndianPaise(result!.totalPaise);

    return Container(
      padding: const EdgeInsets.fromLTRB(21, 21, 21, 19),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF234D91), Color(0xFF172C50)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x29234D91),
            blurRadius: 22,
            offset: Offset(0, 11),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TOTAL PRICE WITH GST',
            style: TextStyle(
              color: Color(0xFFCFDDF5),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            total,
            key: const Key('totalValue'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 35,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.1,
            ),
          ),
          const SizedBox(height: 20),
          Container(height: 1, color: Colors.white.withValues(alpha: 0.18)),
          const SizedBox(height: 15),
          _BreakdownRow(
            label: 'Price before GST',
            value: result == null
                ? '—'
                : formatIndianPaise(result!.basePaise),
          ),
          const SizedBox(height: 11),
          _BreakdownRow(
            label: 'GST (${result?.ratePercent ?? 18}%)',
            value: result == null
                ? '—'
                : formatIndianPaise(result!.gstPaise),
          ),
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Color(0xFFD0DAE9), fontSize: 13),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
)
                                    .hasMatch(newValue.text);
                                return valid ? newValue : oldValue;
                              }),
                            ],
                            style: const TextStyle(
                              color: Color(0xFF17243A),
                              fontSize: 21,
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              hintText: '18',
                              suffixText: '%',
                              suffixStyle: const TextStyle(
                                color: Color(0xFF52627A),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF5F7FB),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 17,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _TotalCard(result: result),
                    const SizedBox(height: 16),
                    if (result != null)
                      SizedBox(
                        height: 54,
                        child: FilledButton.icon(
                          key: const Key('copyTotalButton'),
                          onPressed: _copyTotal,
                          icon: const Icon(Icons.copy_rounded, size: 18),
                          label: const Text(
                            'Copy total amount',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF315EAE),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 22),
                    const Text(
                      'GST is calculated on the entered price and rounded to the nearest paisa.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF7D899A),
                        fontSize: 11.5,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE7ECF4)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D203C68),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF24344D),
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF8994A5),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({required this.result});

  final GstBreakdown? result;

  @override
  Widget build(BuildContext context) {
    final total = result == null
        ? '₹0.00'
        : formatIndianPaise(result!.totalPaise);

    return Container(
      padding: const EdgeInsets.fromLTRB(21, 21, 21, 19),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF234D91), Color(0xFF172C50)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x29234D91),
            blurRadius: 22,
            offset: Offset(0, 11),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TOTAL PRICE WITH GST',
            style: TextStyle(
              color: Color(0xFFCFDDF5),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            total,
            key: const Key('totalValue'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 35,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.1,
            ),
          ),
          const SizedBox(height: 20),
          Container(height: 1, color: Colors.white.withValues(alpha: 0.18)),
          const SizedBox(height: 15),
          _BreakdownRow(
            label: 'Price before GST',
            value: result == null
                ? '—'
                : formatIndianPaise(result!.basePaise),
          ),
          const SizedBox(height: 11),
          _BreakdownRow(
            label: 'GST (${result?.ratePercent ?? 18}%)',
            value: result == null
                ? '—'
                : formatIndianPaise(result!.gstPaise),
          ),
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Color(0xFFD0DAE9), fontSize: 13),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
)
                                    .hasMatch(newValue.text);
                                return valid ? newValue : oldValue;
                              }),
                            ],
                            style: const TextStyle(
                              color: Color(0xFF17243A),
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              prefixText: '₹  ',
                              prefixStyle: const TextStyle(
                                color: Color(0xFF52627A),
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                              hintText: '0.00',
                              hintStyle: const TextStyle(
                                color: Color(0xFFADB7C6),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF5F7FB),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 18,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          const _FieldLabel(
                            title: 'GST percentage',
                            subtitle: 'Enter any GST rate',
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            key: const Key('gstRateField'),
                            controller: _rateController,
                            onChanged: (_) => setState(() {}),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,3}'),
                              ),
                            ],
                            style: const TextStyle(
                              color: Color(0xFF17243A),
                              fontSize: 21,
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              hintText: '18',
                              suffixText: '%',
                              suffixStyle: const TextStyle(
                                color: Color(0xFF52627A),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF5F7FB),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 17,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _TotalCard(result: result),
                    const SizedBox(height: 16),
                    if (result != null)
                      SizedBox(
                        height: 54,
                        child: FilledButton.icon(
                          key: const Key('copyTotalButton'),
                          onPressed: _copyTotal,
                          icon: const Icon(Icons.copy_rounded, size: 18),
                          label: const Text(
                            'Copy total amount',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF315EAE),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 22),
                    const Text(
                      'GST is calculated on the entered price and rounded to the nearest paisa.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF7D899A),
                        fontSize: 11.5,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE7ECF4)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D203C68),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF24344D),
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF8994A5),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({required this.result});

  final GstBreakdown? result;

  @override
  Widget build(BuildContext context) {
    final total = result == null
        ? '₹0.00'
        : formatIndianPaise(result!.totalPaise);

    return Container(
      padding: const EdgeInsets.fromLTRB(21, 21, 21, 19),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF234D91), Color(0xFF172C50)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x29234D91),
            blurRadius: 22,
            offset: Offset(0, 11),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TOTAL PRICE WITH GST',
            style: TextStyle(
              color: Color(0xFFCFDDF5),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            total,
            key: const Key('totalValue'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 35,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.1,
            ),
          ),
          const SizedBox(height: 20),
          Container(height: 1, color: Colors.white.withValues(alpha: 0.18)),
          const SizedBox(height: 15),
          _BreakdownRow(
            label: 'Price before GST',
            value: result == null
                ? '—'
                : formatIndianPaise(result!.basePaise),
          ),
          const SizedBox(height: 11),
          _BreakdownRow(
            label: 'GST (${result?.ratePercent ?? 18}%)',
            value: result == null
                ? '—'
                : formatIndianPaise(result!.gstPaise),
          ),
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Color(0xFFD0DAE9), fontSize: 13),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
