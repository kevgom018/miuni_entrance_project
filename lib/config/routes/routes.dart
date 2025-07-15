import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/presentation/pages/create_service_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/edit_profile_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/edit_service_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/email_verification_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/home_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/log_in_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/profile_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/saved_services_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/service_detail_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/settings_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/sign_up_screen.dart';

Route<MaterialPageRoute> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case '/':
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => HomeScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );

    case '/serviceDetails':
      final arguments = settings.arguments as Map<String, dynamic>;
      return (arguments['fade'] ?? false)
          ? PageRouteBuilder(
              pageBuilder: (_, __, ___) =>
                  ServiceDetailScreen(service: arguments['service']),
              transitionsBuilder: (_, animation, __, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            )
          : MaterialPageRoute(
              builder: (_) =>
                  ServiceDetailScreen(service: arguments['service']),
            );

    case '/savedServices':
      return PageRouteBuilder(
        // TODO: get these from Hive
        pageBuilder: (_, __, ___) => SavedServicesScreen(services: []),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );

    case '/createService':
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => CreateServiceScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );

    case '/editService':
      final service = settings.arguments as ServiceModel;
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => EditServiceScreen(service: service),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );

    case '/signUp':
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => SignUpScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );

    case '/logIn':
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => LogInScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );

    case '/verify':
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => EmailVerificationScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );

    case '/settings':
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => SettingsScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );

    case '/profile':
      final fade = (settings.arguments ?? false) as bool;
      return (fade)
          ? PageRouteBuilder(
              pageBuilder: (_, __, ___) => ProfileScreen(),
              transitionsBuilder: (_, animation, __, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            )
          : MaterialPageRoute(builder: (_) => ProfileScreen());

    case '/editProfile':
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => EditProfileScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );

    default:
      return MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text("Invalid Route")),
          body: const Center(child: Text('Route not found')),
        ),
      );
  }
}
