import 'package:calender_sheduler/const/colors.dart';
import 'package:flutter/material.dart';

class PixelBackground extends StatelessWidget {
  const PixelBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFCDEBFF),
                  Color(0xFFFFFDF8),
                  Color(0xFFEAF7FF),
                ],
              ),
            ),
            child: SizedBox.expand(),
          ),
        ),
        const Positioned(left: 24, top: 28, child: PixelCloud(scale: 0.9)),
        const Positioned(left: 116, top: 40, child: PixelCloud(scale: 0.55)),
        const Positioned(
          right: 44,
          top: 32,
          child: Sparkle(color: Color(0xFFFFCF35), size: 26),
        ),
        const Positioned(
          right: 24,
          top: 64,
          child: Sparkle(color: Color(0xFFFFCF35), size: 22),
        ),
        child,
      ],
    );
  }
}

class PixelCloud extends StatelessWidget {
  const PixelCloud({super.key, this.scale = 1});

  final double scale;

  @override
  Widget build(BuildContext context) {
    final block = 9.0 * scale;
    return SizedBox(
      width: block * 8,
      height: block * 4,
      child: Stack(
        children: [
          _square(block, block * 1, block * 2),
          _square(block, block * 2, block * 1),
          _square(block, block * 3, block * 0),
          _square(block, block * 4, block * 0),
          _square(block, block * 5, block * 1),
          _square(block, block * 6, block * 2),
          _square(block, block * 2, block * 2),
          _square(block, block * 3, block * 2),
          _square(block, block * 4, block * 2),
          _square(block, block * 5, block * 2),
        ],
      ),
    );
  }

  Widget _square(double block, double left, double top) {
    return Positioned(
      left: left,
      top: top,
      child: Container(width: block, height: block, color: Colors.white),
    );
  }
}

class Sparkle extends StatelessWidget {
  const Sparkle({super.key, required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: SparklePainter(color));
  }
}

class SparklePainter extends CustomPainter {
  const SparklePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.square;
    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawLine(
      Offset(center.dx, 2),
      Offset(center.dx, size.height - 2),
      paint,
    );
    canvas.drawLine(
      Offset(2, center.dy),
      Offset(size.width - 2, center.dy),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PixelCard extends StatelessWidget {
  const PixelCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.accentColor = DdomiruniColors.lineBlue,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: DdomiruniColors.paper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: accentColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: 0.55),
            offset: const Offset(3, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) {
      return card;
    }

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: card,
    );
  }
}

class PixelActionButton extends StatelessWidget {
  const PixelActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        height: compact ? 44 : 50,
        padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: compact ? 22 : 24),
            SizedBox(width: compact ? 4 : 8),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    color: compact ? DdomiruniColors.navy : color,
                    fontWeight: FontWeight.w900,
                    fontSize: compact ? 15 : 17,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuTile extends StatelessWidget {
  const MenuTile({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.active,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final IconData icon;
  final Color color;
  final bool active;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        height: compact ? 96 : 120,
        padding: EdgeInsets.symmetric(
          horizontal: 8,
          vertical: compact ? 8 : 12,
        ),
        decoration: BoxDecoration(
          color: DdomiruniColors.paper,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: active ? color : DdomiruniColors.lineBlue,
            width: active ? 3 : 2,
          ),
          boxShadow: [
            BoxShadow(
              color: active
                  ? color.withValues(alpha: 0.22)
                  : const Color(0xFFB8DCFF),
              offset: const Offset(3, 3),
              blurRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: compact ? 34 : 44, color: color),
            SizedBox(height: compact ? 8 : 12),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  color: DdomiruniColors.navy,
                  fontWeight: FontWeight.w900,
                  fontSize: compact ? 17 : 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TopMenu extends StatelessWidget {
  const TopMenu({
    super.key,
    required this.selectedTab,
    required this.onAddTap,
    required this.onTabTap,
    this.compact = false,
  });

  final int selectedTab;
  final VoidCallback onAddTap;
  final ValueChanged<int> onTabTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: MenuTile(
            label: '일정 추가',
            icon: Icons.add_box,
            color: DdomiruniColors.green,
            active: false,
            onTap: onAddTap,
            compact: compact,
          ),
        ),
        SizedBox(width: compact ? 8 : 12),
        Expanded(
          child: MenuTile(
            label: '캘린더',
            icon: Icons.calendar_month,
            color: DdomiruniColors.activeBlue,
            active: selectedTab == 1,
            onTap: () => onTabTap(1),
            compact: compact,
          ),
        ),
        SizedBox(width: compact ? 8 : 12),
        Expanded(
          child: MenuTile(
            label: '친구목록',
            icon: Icons.groups,
            color: DdomiruniColors.purple,
            active: selectedTab == 2,
            onTap: () => onTabTap(2),
            compact: compact,
          ),
        ),
      ],
    );
  }
}

InputDecoration pixelInputDecoration(String label, String hint) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    labelStyle: const TextStyle(
      color: DdomiruniColors.muted,
      fontWeight: FontWeight.w700,
    ),
    hintStyle: const TextStyle(color: Color(0xFFB5B8C7)),
    filled: true,
    fillColor: Colors.white,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: DdomiruniColors.lineBlue, width: 2),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: DdomiruniColors.activeBlue, width: 2),
    ),
  );
}

class RoomFooter extends StatelessWidget {
  const RoomFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: const BoxDecoration(
        color: DdomiruniColors.floor,
        border: Border(top: BorderSide(color: Color(0xFFB8D9FF), width: 2)),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: FloorPainter())),
          const Positioned(left: 14, bottom: 6, child: PixelPlant()),
          const Positioned(right: 16, bottom: 5, child: PixelBooks()),
        ],
      ),
    );
  }
}

class PixelPlant extends StatelessWidget {
  const PixelPlant({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 38,
      height: 42,
      child: CustomPaint(painter: _PixelPlantPainter()),
    );
  }
}

class _PixelPlantPainter extends CustomPainter {
  const _PixelPlantPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final b = size.width / 10;
    final pot = Paint()..color = const Color(0xFFD06B45);
    final potDark = Paint()..color = const Color(0xFF8C3F2D);
    final leaf = Paint()..color = const Color(0xFF44C06B);
    final leafDark = Paint()..color = const Color(0xFF21894B);
    final line = Paint()..color = DdomiruniColors.navy;

    void px(int x, int y, int w, int h, Paint paint) {
      canvas.drawRect(Rect.fromLTWH(x * b, y * b, w * b, h * b), paint);
    }

    px(3, 7, 5, 2, pot);
    px(4, 9, 3, 1, potDark);
    px(2, 6, 7, 1, line);
    px(3, 7, 1, 2, line);
    px(7, 7, 1, 2, line);
    px(4, 3, 2, 3, leaf);
    px(2, 4, 3, 2, leafDark);
    px(6, 3, 3, 2, leaf);
    px(5, 1, 2, 3, leafDark);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PixelBooks extends StatelessWidget {
  const PixelBooks({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 46,
      height: 42,
      child: CustomPaint(painter: _PixelBooksPainter()),
    );
  }
}

class _PixelBooksPainter extends CustomPainter {
  const _PixelBooksPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final b = size.width / 12;
    final line = Paint()..color = DdomiruniColors.navy;
    final red = Paint()..color = const Color(0xFFFF7A9B);
    final blue = Paint()..color = const Color(0xFF65B8FF);
    final yellow = Paint()..color = const Color(0xFFFFCF35);
    final page = Paint()..color = Colors.white;

    void px(int x, int y, int w, int h, Paint paint) {
      canvas.drawRect(Rect.fromLTWH(x * b, y * b, w * b, h * b), paint);
    }

    void book(int x, int y, int w, Paint color) {
      px(x, y, w, 2, color);
      px(x + 1, y + 2, w, 1, page);
      px(x, y, 1, 3, line);
      px(x + w, y, 1, 3, line);
      px(x, y + 3, w + 1, 1, line);
    }

    book(2, 1, 7, red);
    book(1, 4, 8, blue);
    book(3, 7, 7, yellow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FloorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.34);
    const tile = 34.0;
    for (var row = 0; row < 3; row++) {
      for (var col = 0; col < size.width / tile + 1; col++) {
        if ((row + col) % 2 == 0) {
          canvas.drawRect(
            Rect.fromLTWH(col * tile, row * 18.0, tile, 18),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
