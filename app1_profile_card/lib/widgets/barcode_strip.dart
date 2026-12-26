import 'package:material_ui/material_ui.dart';

/// A barcode drawn from the characters of [data]. The same text always draws
/// the same barcode, so it works like a real badge without any package.
class BarcodeStrip extends StatelessWidget {
  const BarcodeStrip({
    super.key,
    required this.data,
    required this.color,
    this.height = 52,
  });

  final String data;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: CustomPaint(painter: _BarcodePainter(data: data, color: color)),
    );
  }
}

class _BarcodePainter extends CustomPainter {
  _BarcodePainter({required this.data, required this.color});

  final String data;
  final Color color;

  /// Widths of alternating bars and gaps. Every character becomes three
  /// bar/gap pairs, with a guard pattern at each end.
  List<int> _units() {
    final units = <int>[2, 1, 2, 1]; // start guard
    for (final code in data.codeUnits) {
      for (var i = 0; i < 3; i++) {
        units.add(1 + ((code >> (i * 2)) % 3)); // bar: 1 to 3 units
        units.add(1 + ((code >> (i * 2 + 1)) % 2)); // gap: 1 to 2 units
      }
    }
    units.addAll([2, 1, 2]); // end guard
    return units;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final units = _units();
    final total = units.fold<int>(0, (sum, unit) => sum + unit);
    final unitWidth = size.width / total;
    final paint = Paint()..color = color;

    var x = 0.0;
    for (var i = 0; i < units.length; i++) {
      final width = units[i] * unitWidth;
      // Even positions are bars, odd positions are gaps.
      if (i.isEven) {
        canvas.drawRect(Rect.fromLTWH(x, 0, width, size.height), paint);
      }
      x += width;
    }
  }

  @override
  bool shouldRepaint(_BarcodePainter oldDelegate) {
    return oldDelegate.data != data || oldDelegate.color != color;
  }
}
