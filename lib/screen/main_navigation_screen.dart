import 'dart:math' as math;

import 'package:calender_sheduler/component/pixel_widgets.dart';
import 'package:calender_sheduler/const/colors.dart';
import 'package:calender_sheduler/model/friend_status.dart';
import 'package:calender_sheduler/model/pressure_level.dart';
import 'package:calender_sheduler/model/study_task.dart';
import 'package:calender_sheduler/screen/calendar_screen.dart';
import 'package:calender_sheduler/screen/friend_screen.dart';
import 'package:calender_sheduler/screen/pressure_home_screen.dart';
import 'package:flutter/material.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedTab = 0;
  int _nextTaskId = 5;
  int _nextFriendId = 5;
  late DateTime _visibleMonth;

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  final List<StudyTask> _tasks = [
    StudyTask(
      id: 1,
      title: '모바일프로그래밍',
      deadline: DateTime(2026, 6, 3),
      totalAmount: 10,
      doneAmount: 10,
      unit: '장',
      importance: 2,
      color: const Color(0xFF80B8FF),
      icon: '📖',
    ),
    StudyTask(
      id: 2,
      title: '기말고사',
      deadline: DateTime(2026, 6, 11),
      totalAmount: 10,
      doneAmount: 6,
      unit: '단원',
      importance: 3,
      color: const Color(0xFFFFA3AD),
      icon: '✏️',
    ),
    StudyTask(
      id: 3,
      title: '과제 마감',
      deadline: DateTime(2026, 6, 15),
      totalAmount: 3,
      doneAmount: 1,
      unit: '개',
      importance: 2,
      color: const Color(0xFFA9EA8B),
      icon: '📋',
    ),
    StudyTask(
      id: 4,
      title: '재입학 신청',
      deadline: DateTime(2026, 6, 24),
      totalAmount: 1,
      doneAmount: 0,
      unit: '건',
      importance: 1,
      color: const Color(0xFFD9B3FF),
      icon: '✉️',
    ),
  ];

  final List<FriendStatus> _friends = [
    const FriendStatus(id: 1, name: '신승민', level: PressureLevel.crisis),
    const FriendStatus(id: 2, name: '김은민', level: PressureLevel.caution),
    const FriendStatus(id: 3, name: '정의현', level: PressureLevel.relaxed),
    const FriendStatus(id: 4, name: '홍길동', level: PressureLevel.crisis),
  ];

  @override
  void initState() {
    super.initState();
    _visibleMonth = DateTime(_today.year, _today.month);
  }

  List<StudyTask> get _activeTasks {
    return _tasks.where((task) => task.remainingAmount > 0).toList()
      ..sort((a, b) => a.deadline.compareTo(b.deadline));
  }

  StudyTask? get _urgentTask =>
      _activeTasks.isEmpty ? null : _activeTasks.first;

  PressureLevel get _overallLevel =>
      calculateOverallLevel(_activeTasks, _today);

  void _selectTab(int index) {
    setState(() {
      _selectedTab = index;
    });
  }

  void _changeMonth(int offset) {
    setState(() {
      _visibleMonth = DateTime(
        _visibleMonth.year,
        _visibleMonth.month + offset,
      );
    });
  }

  void _addTask(StudyTask task) {
    setState(() {
      _tasks.add(task);
      _selectedTab = 0;
    });
  }

  void _deleteTask(int taskId) {
    setState(() {
      _tasks.removeWhere((task) => task.id == taskId);
    });
  }

  void _addProgress(StudyTask task) {
    setState(() {
      final index = _tasks.indexWhere((item) => item.id == task.id);
      if (index == -1) {
        return;
      }
      final current = _tasks[index];
      _tasks[index] = current.copyWith(
        doneAmount: math.min(current.totalAmount, current.doneAmount + 1),
      );
    });
  }

  void _addFriend(String name, PressureLevel level) {
    setState(() {
      _friends.add(FriendStatus(id: _nextFriendId++, name: name, level: level));
    });
  }

  void _openAddTaskSheet({DateTime? initialDate}) {
    final palette = [
      const Color(0xFF80B8FF),
      const Color(0xFFFFA3AD),
      const Color(0xFFA9EA8B),
      const Color(0xFFD9B3FF),
      const Color(0xFFFFCD63),
    ];
    final titleController = TextEditingController();
    final amountController = TextEditingController(text: '10');
    final unitController = TextEditingController(text: '장');
    DateTime selectedDate = initialDate ?? _today.add(const Duration(days: 7));
    int importance = 2;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              decoration: BoxDecoration(
                color: DdomiruniColors.paper,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                ),
                border: Border.all(color: DdomiruniColors.lineBlue, width: 2),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 22,
                    right: 22,
                    top: 22,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 22,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _SheetTitle(icon: Icons.add_task, title: '일정 추가'),
                      const SizedBox(height: 16),
                      TextField(
                        controller: titleController,
                        decoration: pixelInputDecoration(
                          '과목명 또는 할 일',
                          '예: 모바일 프로그래밍',
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: amountController,
                              keyboardType: TextInputType.number,
                              decoration: pixelInputDecoration('공부량', '10'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          SizedBox(
                            width: 90,
                            child: TextField(
                              controller: unitController,
                              decoration: pixelInputDecoration('단위', '장'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _PixelDateButton(
                        date: selectedDate,
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: selectedDate,
                            firstDate: DateTime(2025),
                            lastDate: DateTime(2035),
                          );
                          if (picked != null) {
                            setSheetState(() {
                              selectedDate = picked;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '중요도 $importance',
                        style: const TextStyle(
                          color: DdomiruniColors.navy,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Slider(
                        min: 1,
                        max: 3,
                        divisions: 2,
                        value: importance.toDouble(),
                        activeColor: DdomiruniColors.activeBlue,
                        inactiveColor: const Color(0xFFDCEBFF),
                        label: '$importance',
                        onChanged: (value) {
                          setSheetState(() {
                            importance = value.round();
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: PixelActionButton(
                              label: '취소',
                              icon: Icons.close,
                              color: const Color(0xFFB8C7DA),
                              onTap: () => Navigator.of(context).pop(),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: PixelActionButton(
                              label: '추가',
                              icon: Icons.check,
                              color: DdomiruniColors.activeBlue,
                              onTap: () {
                                final amount =
                                    double.tryParse(
                                      amountController.text.trim(),
                                    ) ??
                                    0;
                                final title = titleController.text.trim();
                                final unit = unitController.text.trim().isEmpty
                                    ? '장'
                                    : unitController.text.trim();
                                if (title.isEmpty || amount <= 0) {
                                  return;
                                }
                                final task = StudyTask(
                                  id: _nextTaskId++,
                                  title: title,
                                  deadline: selectedDate,
                                  totalAmount: amount,
                                  doneAmount: 0,
                                  unit: unit,
                                  importance: importance,
                                  color: palette[_nextTaskId % palette.length],
                                  icon: '📌',
                                );
                                _addTask(task);
                                Navigator.of(context).pop();
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _openTaskDetail(StudyTask task) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: DdomiruniColors.paper,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            border: Border.all(color: DdomiruniColors.lineBlue, width: 2),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SheetTitle(icon: Icons.flag, title: task.title),
                  const SizedBox(height: 14),
                  _PixelInfoLine(
                    label: '마감',
                    value:
                        '${task.deadline.month}월 ${task.deadline.day}일 ${task.dDayLabel(_today)}',
                  ),
                  _PixelInfoLine(
                    label: '남은 양',
                    value: formatAmount(task.remainingAmount, task.unit),
                  ),
                  _PixelInfoLine(
                    label: '오늘 공부량',
                    value: formatAmount(task.dailyNeed(_today), task.unit),
                  ),
                  _PixelInfoLine(
                    label: '오늘 미루면',
                    value: formatAmount(
                      task.delayedDailyNeed(_today),
                      task.unit,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: PixelActionButton(
                          label: '+1 ${task.unit}',
                          icon: Icons.add,
                          color: const Color(0xFF39B66B),
                          onTap: () {
                            _addProgress(task);
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: PixelActionButton(
                          label: '삭제',
                          icon: Icons.delete_outline,
                          color: DdomiruniColors.danger,
                          onTap: () {
                            _deleteTask(task.id);
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _openAddFriendDialog() {
    final controller = TextEditingController();
    PressureLevel selectedLevel = PressureLevel.caution;

    showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: DdomiruniColors.paper,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: const BorderSide(
                  color: DdomiruniColors.lineBlue,
                  width: 2,
                ),
              ),
              title: const Text(
                '친구 추가',
                style: TextStyle(
                  color: DdomiruniColors.navy,
                  fontWeight: FontWeight.w900,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: controller,
                    decoration: pixelInputDecoration('친구 이름', '이름'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<PressureLevel>(
                    initialValue: selectedLevel,
                    decoration: pixelInputDecoration('상태', ''),
                    items: PressureLevel.values
                        .map(
                          (level) => DropdownMenuItem(
                            value: level,
                            child: Text(level.label),
                          ),
                        )
                        .toList(),
                    onChanged: (level) {
                      if (level != null) {
                        setDialogState(() {
                          selectedLevel = level;
                        });
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('취소'),
                ),
                FilledButton(
                  onPressed: () {
                    final name = controller.text.trim();
                    if (name.isEmpty) {
                      return;
                    }
                    _addFriend(name, selectedLevel);
                    Navigator.of(context).pop();
                  },
                  child: const Text('추가'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PixelBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                children: [
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final compact = constraints.maxHeight < 700;
                        return Padding(
                          padding: EdgeInsets.fromLTRB(
                            compact ? 16 : 22,
                            compact ? 16 : 22,
                            compact ? 16 : 22,
                            compact ? 10 : 16,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TopMenu(
                                selectedTab: _selectedTab,
                                compact: compact,
                                onAddTap: () => _openAddTaskSheet(),
                                onTabTap: _selectTab,
                              ),
                              SizedBox(height: compact ? 14 : 18),
                              Expanded(
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 240),
                                  child: SizedBox.expand(
                                    key: ValueKey('page-$_selectedTab'),
                                    child: switch (_selectedTab) {
                                      0 => PressureHomeScreen(
                                        level: _overallLevel,
                                        activeTasks: _activeTasks,
                                        urgentTask: _urgentTask,
                                        today: _today,
                                        onTaskTap: _openTaskDetail,
                                      ),
                                      1 => CalendarScreen(
                                        month: _visibleMonth,
                                        tasks: _tasks,
                                        activeTasks: _activeTasks,
                                        today: _today,
                                        onHomeTap: () => _selectTab(0),
                                        onPrevMonth: () => _changeMonth(-1),
                                        onNextMonth: () => _changeMonth(1),
                                        onDayTap: (date) => _openAddTaskSheet(
                                          initialDate: date,
                                        ),
                                        onTaskTap: _openTaskDetail,
                                      ),
                                      _ => FriendScreen(
                                        friends: _friends,
                                        onHomeTap: () => _selectTab(0),
                                        onAddFriend: _openAddFriendDialog,
                                      ),
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const RoomFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SheetTitle extends StatelessWidget {
  const _SheetTitle({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: DdomiruniColors.activeBlue, size: 28),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: DdomiruniColors.navy,
              fontWeight: FontWeight.w900,
              fontSize: 24,
            ),
          ),
        ),
      ],
    );
  }
}

class _PixelDateButton extends StatelessWidget {
  const _PixelDateButton({required this.date, required this.onTap});

  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: DdomiruniColors.lineBlue, width: 2),
        ),
        child: Row(
          children: [
            const Icon(Icons.event, color: DdomiruniColors.activeBlue),
            const SizedBox(width: 10),
            Text(
              '마감일 ${date.year}.${date.month}.${date.day}',
              style: const TextStyle(
                color: DdomiruniColors.navy,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PixelInfoLine extends StatelessWidget {
  const _PixelInfoLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 94,
            child: Text(
              label,
              style: const TextStyle(
                color: DdomiruniColors.muted,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: DdomiruniColors.navy,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
