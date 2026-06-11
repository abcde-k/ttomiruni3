import 'dart:math' as math;

import 'package:calender_sheduler/model/pressure_level.dart';
import 'package:flutter/material.dart';

class StudyTask {
  const StudyTask({
    required this.id,
    required this.title,
    required this.deadline,
    required this.totalAmount,
    required this.doneAmount,
    required this.unit,
    required this.importance,
    required this.color,
    required this.icon,
  });

  final int id;
  final String title;
  final DateTime deadline;
  final double totalAmount;
  final double doneAmount;
  final String unit;
  final int importance;
  final Color color;
  final String icon;

  double get remainingAmount => math.max(0, totalAmount - doneAmount);
  bool get isDone => remainingAmount <= 0;

  int dDay(DateTime today) {
    return dateOnly(deadline).difference(dateOnly(today)).inDays;
  }

  int workDaysLeft(DateTime today) {
    return math.max(1, dDay(today));
  }

  double dailyNeed(DateTime today) {
    if (remainingAmount <= 0) {
      return 0;
    }
    return remainingAmount / workDaysLeft(today);
  }

  double delayedDailyNeed(DateTime today) {
    if (remainingAmount <= 0) {
      return 0;
    }
    return remainingAmount / math.max(1, workDaysLeft(today) - 1);
  }

  PressureLevel pressureLevel(DateTime today) {
    if (remainingAmount <= 0) {
      return PressureLevel.godLife;
    }

    final dDayValue = dDay(today);
    if (dDayValue < 0) {
      return PressureLevel.disaster;
    }

    final urgency = 1.8 / math.max(1, dDayValue + 1);
    final load = dailyNeed(today) * (0.55 + importance * 0.22);
    final score = urgency + load;

    if (score < 0.85) {
      return PressureLevel.godLife;
    }
    if (score < 1.45) {
      return PressureLevel.relaxed;
    }
    if (score < 3.05) {
      return PressureLevel.caution;
    }
    if (score < 4.8) {
      return PressureLevel.crisis;
    }
    return PressureLevel.disaster;
  }

  String dDayLabel(DateTime today) {
    final value = dDay(today);
    if (value > 0) {
      return 'D-$value';
    }
    if (value == 0) {
      return 'D-DAY';
    }
    return 'D+${value.abs()}';
  }

  StudyTask copyWith({double? doneAmount}) {
    return StudyTask(
      id: id,
      title: title,
      deadline: deadline,
      totalAmount: totalAmount,
      doneAmount: doneAmount ?? this.doneAmount,
      unit: unit,
      importance: importance,
      color: color,
      icon: icon,
    );
  }
}

PressureLevel calculateOverallLevel(
  List<StudyTask> activeTasks,
  DateTime today,
) {
  if (activeTasks.isEmpty) {
    return PressureLevel.godLife;
  }

  final worstIndex = activeTasks
      .map((task) => task.pressureLevel(today).index)
      .reduce(math.max);

  return PressureLevel.values[worstIndex];
}
