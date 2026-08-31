import 'package:flutter/material.dart';

import 'core/di/locator.dart';
import 'core/theme/app_theme.dart';
import 'features/digital_twin/view.dart';

void main() {
  setupLocator();
  runApp(const SmartBmsApp());
}

class SmartBmsApp extends StatelessWidget {
  const SmartBmsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart System',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const DigitalTwinView(),
    );
  }
}
