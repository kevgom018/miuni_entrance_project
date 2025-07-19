import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_event.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/theme/theme_cubit.dart';
import 'package:miuni_entrance_project/presentation/widgets/app_bar.dart';
import 'package:miuni_entrance_project/presentation/widgets/bottom_nav_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AuthCubit authCubit = context.watch<AuthCubit>();
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: buildAppBar(context, authCubit),
      bottomNavigationBar: buildBottomNavigationBar(context, 3),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "Settings",
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Divider(),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Dark Mode",
                    style: TextStyle(
                      fontSize: 20,
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                    ),
                  ),
                  Switch(
                    activeColor: Theme.of(context).cardColor,
                    value: context.watch<ThemeCubit>().state is DarkThemeState,
                    onChanged: (newValue) {
                      context.read<ThemeCubit>().setTheme(
                        newValue ? ThemeMode.dark : ThemeMode.light,
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Divider(),

              const SizedBox(height: 20),

              TextButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.redAccent),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text("Confirm Deletion"),
                        content: Text(
                          "Are you sure you want to delete all saved services? This action cannot be undone.",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: Text(
                              "Cancel",
                              style: TextStyle(
                                color: Theme.of(
                                  context,
                                ).textTheme.bodyMedium?.color,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              context.read<LocalServicesBloc>().add(
                                RemoveAllServices(),
                              );
                              Navigator.of(context).pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "All saved services have been deleted.",
                                  ),
                                ),
                              );
                            },
                            child: Text(
                              "Delete",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Text(
                  " Delete All Saved Services ",
                  style: TextStyle(
                    fontSize: 20,
                    color: Theme.of(
                      context,
                    ).cardColor, // TODO: replace with corresponding text color
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
