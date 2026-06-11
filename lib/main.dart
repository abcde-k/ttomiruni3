import 'package:calender_sheduler/const/colors.dart';
import 'package:calender_sheduler/screen/app_cover_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ko_KR');
  runApp(const CalendarSchedulerApp());
}

class CalendarSchedulerApp extends StatelessWidget {
  const CalendarSchedulerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '또미루니',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: DdomiruniColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: DdomiruniColors.activeBlue,
          brightness: Brightness.light,
        ),
        fontFamilyFallback: const [
          'Noto Sans KR',
          'Apple SD Gothic Neo',
          'Malgun Gothic',
        ],
      ),
      home: const AppCoverScreen(),
    );
  }
}
