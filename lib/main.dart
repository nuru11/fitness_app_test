import 'package:fitness/app/bootstrap.dart';
import 'package:fitness/core/constants.dart';
import 'package:fitness/services/notification_service.dart';
import 'package:flutter/material.dart';

import 'common/colo_extension.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: FitHabeshaConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: TColor.primaryColor1,
        fontFamily: 'Poppins',
      ),
      home: const FitHabeshaBootstrap(),
    );
  }
}
