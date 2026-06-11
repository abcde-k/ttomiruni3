import 'package:calender_sheduler/component/pixel_widgets.dart';
import 'package:calender_sheduler/const/colors.dart';
import 'package:calender_sheduler/model/pressure_level.dart';
import 'package:calender_sheduler/model/study_task.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({
    super.key,
    required this.month,
    required this.tasks,
    required this.activeTasks,
    required this.today,
    required this.onHomeTap,
    required this.onPrevMonth,
    required this.onNextMonth,
    required this.onDayTap,
    required this.onTaskTap,
  });

  final DateTime month;
  final List<StudyTask> tasks;
  final List<StudyTask> activeTasks;
  final DateTime today;
  final VoidCallback onHomeTap;
  final VoidCallback onPrevMonth;
  final VoidCallback onNextMonth;
  final ValueChanged<DateTime> onDayTap;
  final ValueChanged<StudyTask> onTaskTap;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime? _selectedDay;

  List<StudyTask> _eventsFor(DateTime day) {
    return widget.tasks
        .where((task) => isSameDate(task.deadline, day))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final urgent = widget.activeTasks.isEmpty ? null : widget.activeTasks.first;
    final selectedTasks = _selectedDay == null
        ? <StudyTask>[]
        : _eventsFor(_selectedDay!);

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 560;
        return Column(
          key: widget.key,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                _PixelIconButton(
                  icon: Icons.chevron_left,
                  compact: compact,
                  onTap: widget.onPrevMonth,
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Sparkle(
                        color: const Color(0xFFFFCF35),
                        size: compact ? 15 : 18,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          '${widget.month.year}년 ${widget.month.month}월',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: DdomiruniColors.navy,
                            fontWeight: FontWeight.w900,
                            fontSize: compact ? 23 : 29,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Sparkle(
                        color: const Color(0xFF62D6EE),
                        size: compact ? 14 : 17,
                      ),
                    ],
                  ),
                ),
                _PixelIconButton(
                  icon: Icons.chevron_right,
                  compact: compact,
                  onTap: widget.onNextMonth,
                ),
              ],
            ),
            SizedBox(height: compact ? 6 : 12),
            Expanded(
              child: PixelCard(
                padding: EdgeInsets.all(compact ? 5 : 8),
                child: LayoutBuilder(
                  builder: (context, calendarConstraints) {
                    final rowHeight =
                        ((calendarConstraints.maxHeight - (compact ? 28 : 36)) /
                                6)
                            .clamp(
                              compact ? 34.0 : 48.0,
                              compact ? 52.0 : 66.0,
                            );
                    return TableCalendar<StudyTask>(
                      locale: 'ko_KR',
                      firstDay: DateTime.utc(2020),
                      lastDay: DateTime.utc(2035, 12, 31),
                      focusedDay: widget.month,
                      availableCalendarFormats: const {
                        CalendarFormat.month: '월',
                      },
                      calendarFormat: CalendarFormat.month,
                      rowHeight: rowHeight,
                      daysOfWeekHeight: compact ? 22 : 32,
                      startingDayOfWeek: StartingDayOfWeek.sunday,
                      headerVisible: false,
                      selectedDayPredicate: (day) =>
                          _selectedDay != null &&
                          isSameDate(_selectedDay!, day),
                      eventLoader: _eventsFor,
                      onDaySelected: (selectedDay, focusedDay) {
                        setState(() {
                          _selectedDay = selectedDay;
                        });
                        if (_eventsFor(selectedDay).isEmpty) {
                          widget.onDayTap(selectedDay);
                        }
                      },
                      daysOfWeekStyle: const DaysOfWeekStyle(
                        weekdayStyle: TextStyle(
                          color: DdomiruniColors.navy,
                          fontWeight: FontWeight.w900,
                        ),
                        weekendStyle: TextStyle(
                          color: Color(0xFFE94444),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      calendarStyle: CalendarStyle(
                        outsideDaysVisible: true,
                        markersMaxCount: 3,
                        cellMargin: EdgeInsets.all(compact ? 2 : 4),
                        defaultTextStyle: TextStyle(
                          color: DdomiruniColors.navy,
                          fontSize: compact ? 16 : 18,
                          fontWeight: FontWeight.w900,
                        ),
                        outsideTextStyle: TextStyle(
                          color: const Color(0xFFB7BBC9),
                          fontSize: compact ? 15 : 17,
                          fontWeight: FontWeight.w800,
                        ),
                        weekendTextStyle: TextStyle(
                          color: const Color(0xFFE94444),
                          fontSize: compact ? 16 : 18,
                          fontWeight: FontWeight.w900,
                        ),
                        todayDecoration: BoxDecoration(
                          color: const Color(0xFFFFF3C7),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: const Color(0xFFFFC738),
                            width: 2,
                          ),
                        ),
                        selectedDecoration: BoxDecoration(
                          color: DdomiruniColors.activeBlue,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        selectedTextStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      calendarBuilders: CalendarBuilders(
                        markerBuilder: (context, day, tasks) {
                          if (tasks.isEmpty) {
                            return null;
                          }
                          return Positioned(
                            bottom: compact ? 2 : 4,
                            child: Wrap(
                              spacing: 2,
                              children: tasks.take(3).map((task) {
                                return Container(
                                  width: compact ? 6 : 8,
                                  height: compact ? 6 : 8,
                                  color: task.color,
                                );
                              }).toList(),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: compact ? 6 : 10),
            SizedBox(
              height: compact ? 58 : 78,
              child: selectedTasks.isNotEmpty
                  ? ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: selectedTasks.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final task = selectedTasks[index];
                        return SizedBox(
                          width: 280,
                          child: _TaskListTile(
                            task: task,
                            today: widget.today,
                            compact: compact,
                            onTap: () => widget.onTaskTap(task),
                          ),
                        );
                      },
                    )
                  : _UpcomingCard(
                      count: widget.activeTasks.length,
                      urgent: urgent,
                      today: widget.today,
                      compact: compact,
                      onTap: urgent == null
                          ? null
                          : () => widget.onTaskTap(urgent),
                    ),
            ),
            SizedBox(height: compact ? 6 : 10),
            Center(
              child: SizedBox(
                width: compact ? 112 : 128,
                child: PixelActionButton(
                  label: '홈',
                  icon: Icons.home,
                  color: DdomiruniColors.activeBlue,
                  compact: true,
                  onTap: widget.onHomeTap,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TaskListTile extends StatelessWidget {
  const _TaskListTile({
    required this.task,
    required this.today,
    required this.compact,
    required this.onTap,
  });

  final StudyTask task;
  final DateTime today;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final level = task.pressureLevel(today);
    return PixelCard(
      onTap: onTap,
      accentColor: task.color,
      padding: EdgeInsets.all(compact ? 7 : 14),
      child: Row(
        children: [
          Text(task.icon, style: TextStyle(fontSize: compact ? 18 : 28)),
          SizedBox(width: compact ? 8 : 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    color: DdomiruniColors.navy,
                    fontWeight: FontWeight.w900,
                    fontSize: compact ? 13 : 17,
                  ),
                ),
                Text(
                  '오늘 ${formatAmount(task.dailyNeed(today), task.unit)} · 미루면 ${formatAmount(task.delayedDailyNeed(today), task.unit)}',
                  style: TextStyle(
                    color: DdomiruniColors.muted,
                    fontWeight: FontWeight.w700,
                    fontSize: compact ? 10 : 14,
                  ),
                ),
              ],
            ),
          ),
          Text(
            level.label,
            style: TextStyle(
              color: level.textColor,
              fontWeight: FontWeight.w900,
              fontSize: compact ? 14 : 16,
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingCard extends StatelessWidget {
  const _UpcomingCard({
    required this.count,
    required this.urgent,
    required this.today,
    required this.compact,
    required this.onTap,
  });

  final int count;
  final StudyTask? urgent;
  final DateTime today;
  final bool compact;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PixelCard(
      onTap: onTap,
      padding: EdgeInsets.all(compact ? 7 : 16),
      child: Row(
        children: [
          Container(
            width: compact ? 40 : 56,
            height: compact ? 40 : 56,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF6FF),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF2B81D6), width: 2),
            ),
            child: Icon(
              Icons.alarm,
              color: const Color(0xFF1B70C9),
              size: compact ? 23 : 34,
            ),
          ),
          SizedBox(width: compact ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '예정된 마감 $count건',
                  style: TextStyle(
                    color: DdomiruniColors.navy,
                    fontWeight: FontWeight.w900,
                    fontSize: compact ? 14 : 20,
                  ),
                ),
                SizedBox(height: compact ? 1 : 4),
                Text(
                  urgent == null
                      ? '현재 남은 마감이 없습니다.'
                      : '가장 임박한 마감은 ${urgent!.dDayLabel(today)} 입니다.',
                  style: TextStyle(
                    color: DdomiruniColors.muted,
                    fontWeight: FontWeight.w700,
                    fontSize: compact ? 11 : 15,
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

class _PixelIconButton extends StatelessWidget {
  const _PixelIconButton({
    required this.icon,
    required this.compact,
    required this.onTap,
  });

  final IconData icon;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        width: compact ? 44 : 54,
        height: compact ? 44 : 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: DdomiruniColors.lineBlue, width: 2),
        ),
        child: Icon(icon, color: DdomiruniColors.navy, size: compact ? 26 : 30),
      ),
    );
  }
}
