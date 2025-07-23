import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/core/constants/strings.dart';
import 'package:miuni_entrance_project/config/routes/routes.dart';
import 'package:miuni_entrance_project/config/themes/app_theme.dart';
import 'package:miuni_entrance_project/injection_container.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_event.dart';
import 'package:miuni_entrance_project/presentation/cubits/generation/generation_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/service/service_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/theme/theme_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_cubit.dart';
import 'package:sizer/sizer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ThemeCubit>()),
        BlocProvider(
          create: (context) =>
              sl<RemoteServicesBloc>()..add(const FetchServices()),
        ),
        BlocProvider(create: (context) => sl<AuthCubit>()),
        BlocProvider(
          create: (context) =>
              sl<LocalServicesBloc>()..add(const GetSavedServices()),
        ),
        BlocProvider(create: (context) => sl<ServiceCubit>()),
        BlocProvider(create: (context) => sl<GenerationCubit>()),
        BlocProvider(create: (context) => sl<UserViewerCubit>()),
      ],
      child: Builder(
        builder: (context) {
          return
          // TODO: use this for remaining reactive sizes.
          // Convert all sizes using these measurements as a reference:
          // height of test device: 874.0
          // width of test device: 402.0
          Sizer(
            builder: (context, orientation, deviceType) => MaterialApp(
              debugShowCheckedModeBanner: false,
              title: appName,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: context.watch<ThemeCubit>().state is LightThemeState
                  ? ThemeMode.light
                  : ThemeMode.dark,
              initialRoute: '/',
              onGenerateRoute: onGenerateRoute,
            ),
          );
        },
      ),
    );
  }
}
