import 'dart:async';

import 'package:bravoo/presentation/features/draw_page/widgets/timer_card_wiget.dart';
import 'package:bravoo/presentation/shared/app_text.dart';
import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CountdownWidget extends StatefulWidget {
  const CountdownWidget({super.key});

  @override
  State<CountdownWidget> createState() => _CountdownWidgetState();
}

class _CountdownWidgetState extends State<CountdownWidget> {
  static const countdownDuration = Duration(days: 3);
  Duration duration = countdownDuration;
  Timer? timer;

  bool isCountdown = true;

  @override
  void initState() {
    super.initState();
    startTimer();
    reset();
  }

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (_) => addTime());
  }

  void reset() {
    if (isCountdown) {
      setState(() => duration = countdownDuration);
    }
  }

  void addTime() {
    setState(() {
      final seconds = duration.inSeconds - 1;

      if (seconds < 0) {
        duration = countdownDuration;
      } else {
        duration = Duration(seconds: seconds);
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final days = twoDigits(duration.inDays);
    final hours = twoDigits(duration.inHours.remainder(24));
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    final timeUnits = [
      {'time': days, 'header': 'Days'},
      {'time': hours, 'header': 'Hours'},
      {'time': minutes, 'header': 'Mins'},
      {'time': seconds, 'header': 'Secs'},
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < timeUnits.length; i++) ...[
          TimerCardWidget(
            time: timeUnits[i]['time'] as String,
            header: timeUnits[i]['header'] as String,
          ),
          if (i < timeUnits.length - 1)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: AppText(text: ':', color: AppColors.white),
            ),
        ],
      ],
    );
  }

  Widget buildTime() {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final days = twoDigits(duration.inDays);
    final hours = twoDigits(duration.inHours.remainder(24));
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    final timeUnits = [
      {'time': days, 'header': 'Days'},
      {'time': hours, 'header': 'Hours'},
      {'time': minutes, 'header': 'Mins'},
      {'time': seconds, 'header': 'Secs'},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < timeUnits.length; i++) ...[
          TimerCardWidget(
            time: timeUnits[i]['time'] as String,
            header: timeUnits[i]['header'] as String,
          ),
          if (i < timeUnits.length - 1)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: AppText(text: ':', color: AppColors.white),
            ),
        ],
      ],
    );
  }
}
