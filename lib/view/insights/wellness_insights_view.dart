import 'package:fitness/data/progress_repository.dart';
import 'package:fitness/services/coaching_messages.dart';
import 'package:flutter/material.dart';

import '../../common/colo_extension.dart';

class WellnessInsightsView extends StatelessWidget {
  const WellnessInsightsView({super.key});

  @override
  Widget build(BuildContext context) {
    final weekly = ProgressRepository.instance.weeklyCompletionCount();
    final last7 = ProgressRepository.instance.last7DayCounts();
    final maxY = last7.isEmpty
        ? 1
        : (last7.reduce((a, b) => a > b ? a : b) + 1).clamp(1, 20);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.white,
        elevation: 0,
        iconTheme: IconThemeData(color: TColor.black),
        title: Text(
          'Wellness insights',
          style: TextStyle(
            color: TColor.black,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      backgroundColor: TColor.white,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'This week',
            style: TextStyle(
              color: TColor.black,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            CoachingMessages.weeklySummary(weekly),
            style: TextStyle(color: TColor.gray, fontSize: 14, height: 1.4),
          ),
          const SizedBox(height: 8),
          Text(
            'Workouts logged: $weekly',
            style: TextStyle(
              color: TColor.primaryColor1,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Last 7 days',
            style: TextStyle(
              color: TColor.black,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 160,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (i) {
                final h = maxY > 0 ? (last7[i] / maxY) : 0.0;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '${last7[i]}',
                          style: TextStyle(
                            fontSize: 10,
                            color: TColor.gray,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          height: 4 + 100 * h,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: TColor.primaryG),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Mon → Sun (approx.)',
            style: TextStyle(color: TColor.gray, fontSize: 11),
          ),
          const SizedBox(height: 24),
          Text(
            'Tips',
            style: TextStyle(
              color: TColor.black,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          _tip('Hydrate with water around injera-heavy meals.'),
          _tip('Walk 10 minutes after lunch when you can.'),
          _tip('Prioritize sleep — recovery drives your next workout.'),
        ],
      ),
    );
  }

  static Widget _tip(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle_outline, size: 18, color: TColor.primaryColor1),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: TColor.gray, fontSize: 13, height: 1.35),
            ),
          ),
        ],
      ),
    );
  }
}
