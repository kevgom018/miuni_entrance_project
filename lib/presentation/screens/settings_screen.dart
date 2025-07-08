import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/theme_cubit.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        title: Text("Settings", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
          child: Column(
            children: [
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
                clipBehavior: Clip.antiAlias,
                onPressed: () {},
                child: Text(
                  " Delete All Saved Services ",
                  style: TextStyle(
                    fontSize: 20,
                    color: Theme.of(context).cardColor,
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
