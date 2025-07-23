import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/presentation/pages/chat_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/search_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/services/create_service_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/auth/edit_profile_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/services/edit_service_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/services/home_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/auth/log_in_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/auth/profile_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/services/saved_services_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/services/service_detail_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/settings_screen.dart';
import 'package:miuni_entrance_project/presentation/pages/auth/sign_up_screen.dart';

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
      final arguments = settings.arguments as Map<String, dynamic>?;
      return (arguments?['fade'] ?? false)
          ? PageRouteBuilder(
              pageBuilder: (_, __, ___) => ServiceDetailScreen(),
              transitionsBuilder: (_, animation, __, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            )
          : MaterialPageRoute(builder: (_) => ServiceDetailScreen());

    case '/savedServices':
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => SavedServicesScreen(),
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
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => EditServiceScreen(),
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

    case '/search':
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => SearchScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );

    case '/chat':
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => ChatScreen(),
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
