import 'package:fitness/core/constants.dart';
import 'package:flutter/material.dart';

import '../../common/colo_extension.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.white,
        elevation: 0,
        iconTheme: IconThemeData(color: TColor.black),
        title: Text(
          'Privacy',
          style: TextStyle(
            color: TColor.black,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      backgroundColor: TColor.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${FitHabeshaConstants.appName} — Alpha privacy notice',
              style: TextStyle(
                color: TColor.black,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'This MVP stores your profile, workout completions, and preferences '
              'on your device only (SharedPreferences). We do not send your health '
              'data to our servers in this build.\n\n'
              'Debug builds log anonymous screen and workout events to the console '
              'for product improvement — replace with Firebase or PostHog when you '
              'launch broadly.\n\n'
              'Weekly reminders use the system notification channel “Wellness reminders”. '
              'You can turn them off in Android settings.\n\n'
              'Nutrition tips are educational, not medical advice. Consult a clinician '
              'for conditions or special diets.\n\n'
              'Contact: helensitota7@gmail.com (from FitHabesha proposal).',
              style: TextStyle(
                color: TColor.gray,
                fontSize: 14,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
