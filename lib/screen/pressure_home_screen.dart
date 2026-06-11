import 'dart:math' as math;

import 'package:calender_sheduler/component/pixel_face.dart';
import 'package:calender_sheduler/component/pixel_widgets.dart';
import 'package:calender_sheduler/const/colors.dart';
import 'package:calender_sheduler/model/pressure_level.dart';
import 'package:calender_sheduler/model/study_task.dart';
import 'package:flutter/material.dart';

class PressureHomeScreen extends StatelessWidget {
  const PressureHomeScreen({
    super.key,
    required this.level,
    required this.activeTasks,
    required this.urgentTask,
    required this.today,
    required this.onTaskTap,
  });

  final PressureLevel level;
  final List<StudyTask> activeTasks;
  final StudyTask? urgentTask;
  final DateTime today;
  final ValueChanged<StudyTask> onTaskTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 560;
        final heroSize = (constraints.maxHeight - (compact ? 248 : 288)).clamp(
          compact ? 150.0 : 220.0,
          compact ? 236.0 : 300.0,
        );

        return Column(
          key: key,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Sparkle(
                  color: const Color(0xFFFFCF35),
                  size: compact ? 18 : 22,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '오늘의 압박도',
                        style: TextStyle(
                          color: DdomiruniColors.navy,
                          fontWeight: FontWeight.w900,
                          fontSize: compact ? 27 : 32,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        level.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: DdomiruniColors.muted,
                          fontWeight: FontWeight.w800,
                          fontSize: compact ? 14 : 17,
                        ),
                      ),
                    ],
                  ),
                ),
                _PixelSpeechBubble(level: level, compact: compact),
              ],
            ),
            SizedBox(height: compact ? 8 : 12),
            _PressureHero(level: level, size: heroSize),
            SizedBox(height: compact ? 6 : 10),
            LevelRail(activeLevel: level, compact: compact),
            const Spacer(),
            _UpcomingCard(
              activeTasks: activeTasks,
              urgentTask: urgentTask,
              today: today,
              compact: compact,
              onTap: urgentTask == null ? null : () => onTaskTap(urgentTask!),
            ),
          ],
        );
      },
    );
  }
}

class _PressureHero extends StatelessWidget {
  const _PressureHero({required this.level, required this.size});

  final PressureLevel level;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: Size.square(size - 4),
              painter: _PressureRingPainter(level),
            ),
            SizedBox.square(
              dimension: size * 0.68,
              child: PixelFace(level: level),
            ),
          ],
        ),
      ),
    );
  }
}

class _PressureRingPainter extends CustomPainter {
  const _PressureRingPainter(this.level);

  final PressureLevel level;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.42;
    final basePaint = Paint()
      ..color = const Color(0xFFB3D6FF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    final arcPaint = Paint()
      ..color = level.faceColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.square;

    canvas.drawCircle(center, radius, basePaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius + 8),
      -math.pi / 2,
      math.pi * (0.35 + level.index * 0.12),
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _PressureRingPainter oldDelegate) {
    return oldDelegate.level != level;
  }
}

class _PixelSpeechBubble extends StatelessWidget {
  const _PixelSpeechBubble({required this.level, required this.compact});

  final PressureLevel level;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: compact ? 50 : 58,
      height: compact ? 44 : 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: DdomiruniColors.navy, width: 2),
      ),
      child: Center(
        child: Icon(
          Icons.favorite,
          color: level.textColor,
          size: compact ? 22 : 25,
        ),
      ),
    );
  }
}

class _UpcomingCard extends StatelessWidget {
  const _UpcomingCard({
    required this.activeTasks,
    required this.urgentTask,
    required this.today,
    required this.onTap,
    required this.compact,
  });

  final List<StudyTask> activeTasks;
  final StudyTask? urgentTask;
  final DateTime today;
  final VoidCallback? onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final urgent = urgentTask;
    return PixelCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: compact ? 48 : 56,
            height: compact ? 48 : 56,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF6FF),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF2B81D6), width: 2),
            ),
            child: Icon(
              Icons.alarm,
              color: const Color(0xFF1B70C9),
              size: compact ? 28 : 34,
            ),
          ),
          SizedBox(width: compact ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '예정된 마감 ${activeTasks.length}건',
                  style: const TextStyle(
                    color: DdomiruniColors.navy,
                    fontWeight: FontWeight.w900,
                    fontSize: 19,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  urgent == null
                      ? '현재 남은 마감이 없습니다.'
                      : '가장 임박한 마감은 ${urgent.dDayLabel(today)} 입니다.',
                  style: const TextStyle(
                    color: DdomiruniColors.muted,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right,
            color: DdomiruniColors.activeBlue,
            size: 34,
          ),
        ],
      ),
    );
  }
}
