import 'package:calender_sheduler/model/pressure_level.dart';

class FriendStatus {
  const FriendStatus({
    required this.id,
    required this.name,
    required this.level,
  });

  final int id;
  final String name;
  final PressureLevel level;
}
