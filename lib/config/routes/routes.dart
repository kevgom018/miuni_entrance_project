import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/data/models/service_model.dart';
import 'package:miuni_entrance_project/presentation/screens/home_screen.dart';
import 'package:miuni_entrance_project/presentation/screens/service_detail_screen.dart';
import 'package:miuni_entrance_project/presentation/screens/settings_screen.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case '/':
      return MaterialPageRoute(builder: (_) => HomeScreen());

    case '/ServiceDetails':
      final service = settings.arguments as ServiceModel;
      return MaterialPageRoute(
        builder: (_) => ServiceDetailScreen(service: service),
      );

    // case '/SavedServices':
    //   return MaterialPageRoute(builder: (_) => const SavedServices());

    case '/settings':
      return MaterialPageRoute(builder: (_) => SettingsScreen());

    default:
      return MaterialPageRoute(
        builder: (_) =>
            const Scaffold(body: Center(child: Text('Route not found'))),
      );
  }
}
