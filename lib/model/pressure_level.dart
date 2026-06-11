import 'package:flutter/material.dart';

enum PressureLevel { godLife, relaxed, caution, crisis, disaster }

extension PressureLevelInfo on PressureLevel {
  String get label {
    return switch (this) {
      PressureLevel.godLife => '매우 여유',
      PressureLevel.relaxed => '여유',
      PressureLevel.caution => '주의',
      PressureLevel.crisis => '압박 높음',
      PressureLevel.disaster => '위기',
    };
  }

  String get subtitle {
    return switch (this) {
      PressureLevel.godLife => '마감까지 여유 있어요!',
      PressureLevel.relaxed => '아직 여유가 있지만 페이스를 지켜요.',
      PressureLevel.caution => '마감까지 힘내요!',
      PressureLevel.crisis => '오늘 미루면 내일이 꽤 무거워져요.',
      PressureLevel.disaster => '지금 바로 하나부터 처리해야 해요.',
    };
  }

  Color get faceColor {
    return switch (this) {
      PressureLevel.godLife => const Color(0xFFA9E86D),
      PressureLevel.relaxed => const Color(0xFFE4E95B),
      PressureLevel.caution => const Color(0xFFFFD64D),
      PressureLevel.crisis => const Color(0xFFFF786D),
      PressureLevel.disaster => const Color(0xFF5B6068),
    };
  }

  Color get borderColor {
    return switch (this) {
      PressureLevel.godLife => const Color(0xFF48AE50),
      PressureLevel.relaxed => const Color(0xFF9BB83A),
      PressureLevel.caution => const Color(0xFFE99F00),
      PressureLevel.crisis => const Color(0xFFD8473F),
      PressureLevel.disaster => const Color(0xFF20232A),
    };
  }

  Color get softColor {
    return switch (this) {
      PressureLevel.godLife => const Color(0xFFEFFFF1),
      PressureLevel.relaxed => const Color(0xFFFFFFD8),
      PressureLevel.caution => const Color(0xFFFFF3C7),
      PressureLevel.crisis => const Color(0xFFFFE4E3),
      PressureLevel.disaster => const Color(0xFFE7E9ED),
    };
  }

  Color get textColor {
    return switch (this) {
      PressureLevel.godLife => const Color(0xFF40A947),
      PressureLevel.relaxed => const Color(0xFF8BAB27),
      PressureLevel.caution => const Color(0xFFF0A000),
      PressureLevel.crisis => const Color(0xFFD83F3F),
      PressureLevel.disaster => const Color(0xFF242830),
    };
  }
}

DateTime dateOnly(DateTime value) {
  return DateTime(value.year, value.month, value.day);
}

bool isSameDate(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

String formatAmount(double amount, String unit) {
  final text = amount == amount.roundToDouble()
      ? amount.toInt().toString()
      : amount.toStringAsFixed(1);
  return '$text$unit';
}
