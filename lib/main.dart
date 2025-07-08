import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/core/constants/strings.dart';
import 'package:miuni_entrance_project/config/routes/routes.dart';
import 'package:miuni_entrance_project/core/themes/app_theme.dart';

void main() {
  // TODO: add firebase use to run app with stored data
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: AppTheme.darkTheme,
      initialRoute: '/',
      onGenerateRoute: onGenerateRoute,
    );
  }
}
