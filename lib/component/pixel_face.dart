import 'package:calender_sheduler/model/pressure_level.dart';
import 'package:flutter/material.dart';

class PixelFace extends StatelessWidget {
  const PixelFace({super.key, required this.level, this.small = false});

  final PressureLevel level;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: PixelFacePainter(level: level, small: small),
    );
  }
}

class PixelFacePainter extends CustomPainter {
  const PixelFacePainter({required this.level, required this.small});

  final PressureLevel level;
  final bool small;

  @override
  void paint(Canvas canvas, Size size) {
    final side = size.shortestSide;
    final origin = Offset((size.width - side) / 2, (size.height - side) / 2);
    final block = side / 28;

    Paint fill(Color color) {
      return Paint()
        ..color = color
        ..isAntiAlias = false;
    }

    void px(int x, int y, Color color, [int w = 1, int h = 1]) {
      canvas.drawRect(
        Rect.fromLTWH(
          origin.dx + x * block,
          origin.dy + y * block,
          w * block,
          h * block,
        ),
        fill(color),
      );
    }

    void cells(List<List<int>> values, Color color) {
      for (final value in values) {
        px(
          value[0],
          value[1],
          color,
          value.length > 2 ? value[2] : 1,
          value.length > 3 ? value[3] : 1,
        );
      }
    }

    if (level == PressureLevel.godLife) {
      cells([
        [10, 1, 8, 1],
        [9, 2, 1, 1],
        [18, 2, 1, 1],
      ], const Color(0xFFFFD83C));
    }

    if (level == PressureLevel.disaster) {
      cells([
        [8, 2],
        [7, 3, 2, 1],
        [9, 4],
        [19, 4],
        [20, 3, 2, 1],
        [20, 2],
      ], const Color(0xFF242830));
    }

    _drawRoundBody(px);
    _drawFeatures(cells, px);

    if (!small) {
      cells([
        [8, 8, 3, 1],
        [9, 7, 2, 1],
        [12, 6, 1, 1],
      ], Colors.white.withValues(alpha: 0.82));
    }

    if (level == PressureLevel.crisis) {
      cells([
        [6, 6],
        [6, 7],
        [21, 6],
        [21, 7],
      ], const Color(0xFF70D4FF));
    }
  }

  void _drawRoundBody(
    void Function(int x, int y, Color color, [int w, int h]) px,
  ) {
    const rows = <int, List<int>>{
      4: [10, 8],
      5: [8, 12],
      6: [7, 14],
      7: [6, 16],
      8: [5, 18],
      9: [5, 18],
      10: [4, 20],
      11: [4, 20],
      12: [4, 20],
      13: [4, 20],
      14: [4, 20],
      15: [4, 20],
      16: [5, 18],
      17: [5, 18],
      18: [6, 16],
      19: [7, 14],
      20: [8, 12],
      21: [10, 8],
    };

    for (final entry in rows.entries) {
      final y = entry.key;
      final start = entry.value[0];
      final width = entry.value[1];
      px(start, y, level.faceColor, width);
    }

    final borderRows = <int, List<int>>{
      4: [10, 8],
      5: [8, 2, 18, 2],
      6: [7, 2, 19, 2],
      7: [6, 2, 20, 2],
      8: [5, 2, 21, 2],
      9: [5, 1, 22, 1],
      10: [4, 2, 22, 2],
      11: [4, 1, 23, 1],
      12: [4, 1, 23, 1],
      13: [4, 1, 23, 1],
      14: [4, 1, 23, 1],
      15: [4, 2, 22, 2],
      16: [5, 1, 22, 1],
      17: [5, 2, 21, 2],
      18: [6, 2, 20, 2],
      19: [7, 2, 19, 2],
      20: [8, 2, 18, 2],
      21: [10, 8],
    };

    for (final entry in borderRows.entries) {
      final parts = entry.value;
      for (var i = 0; i < parts.length; i += 2) {
        px(parts[i], entry.key, level.borderColor, parts[i + 1]);
      }
    }
  }

  void _drawFeatures(
    void Function(List<List<int>> values, Color color) cells,
    void Function(int x, int y, Color color, [int w, int h]) px,
  ) {
    const ink = Color(0xFF27251F);

    switch (level) {
      case PressureLevel.godLife:
      case PressureLevel.relaxed:
        cells([
          [9, 12],
          [10, 11],
          [11, 10],
          [12, 11],
          [13, 12],
          [17, 12],
          [18, 11],
          [19, 10],
          [20, 11],
          [21, 12],
        ], ink);
        break;
      case PressureLevel.caution:
        cells([
          [10, 12, 3, 1],
          [17, 12, 3, 1],
        ], ink);
        break;
      case PressureLevel.crisis:
        cells([
          [10, 10],
          [11, 11],
          [12, 12],
          [20, 10],
          [19, 11],
          [18, 12],
        ], ink);
        break;
      case PressureLevel.disaster:
        cells([
          [9, 10],
          [11, 10],
          [10, 11],
          [9, 12],
          [11, 12],
          [18, 10],
          [20, 10],
          [19, 11],
          [18, 12],
          [20, 12],
        ], ink);
        break;
    }

    switch (level) {
      case PressureLevel.godLife:
      case PressureLevel.relaxed:
        cells([
          [10, 16],
          [11, 17],
          [12, 18, 5, 1],
          [17, 17],
          [18, 16],
        ], ink);
        break;
      case PressureLevel.caution:
        cells([
          [11, 17, 7, 1],
        ], ink);
        break;
      case PressureLevel.crisis:
      case PressureLevel.disaster:
        cells([
          [9, 18],
          [10, 17],
          [11, 16, 6, 1],
          [17, 17],
          [18, 18],
        ], ink);
        break;
    }

    if (!small) {
      cells([
        [7, 14, 3, 1],
        [8, 15, 4, 1],
        [19, 14, 3, 1],
        [18, 15, 4, 1],
      ], const Color(0xFFFF8DA4));
    }

    if (level == PressureLevel.caution) {
      px(13, 13, const Color(0xFFE9A800), 2);
    }
  }

  @override
  bool shouldRepaint(covariant PixelFacePainter oldDelegate) {
    return oldDelegate.level != level || oldDelegate.small != small;
  }
}

class LevelRail extends StatelessWidget {
  const LevelRail({super.key, required this.activeLevel, this.compact = false});

  final PressureLevel activeLevel;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: PressureLevel.values.map((level) {
        final active = level == activeLevel;
        return Expanded(
          child: Column(
            children: [
              SizedBox(
                height: compact ? 56 : 66,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (active)
                      Container(
                        width: compact ? 50 : 58,
                        height: compact ? 50 : 58,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: level.textColor, width: 3),
                        ),
                      ),
                    SizedBox.square(
                      dimension: compact ? 40 : 48,
                      child: PixelFace(level: level, small: true),
                    ),
                  ],
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  level.label,
                  maxLines: 1,
                  style: TextStyle(
                    color: level.textColor,
                    fontWeight: FontWeight.w900,
                    fontSize: compact ? 12 : 14,
                  ),
                ),
              ),
              SizedBox(
                height: compact ? 10 : 14,
                child: active
                    ? Icon(
                        Icons.arrow_drop_up,
                        color: level.textColor,
                        size: compact ? 22 : 26,
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
