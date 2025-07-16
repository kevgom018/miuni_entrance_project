import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_state.dart';
import 'package:miuni_entrance_project/presentation/cubits/theme/theme_cubit.dart';
import 'package:miuni_entrance_project/presentation/widgets/bottom_nav_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AuthCubit authCubit = context.read<AuthCubit>();
    return Scaffold(
      bottomNavigationBar: buildBottomNavigationBar(context, 3),
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        title: Text("Settings", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        actions: [
          IconButton(
            padding: EdgeInsets.only(right: 28),
            icon: (authCubit.state.user?.photoURL != null)
                ? Container(
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    width: 35,
                    height: 35,
                    child: Image.network("${authCubit.state.user?.photoURL}"),
                  )
                : Icon(
                    (authCubit.state is AuthLoggedIn)
                        ? Icons.account_circle_outlined
                        : Icons.login,
                    size: 35,
                  ),
            onPressed: () {
              (authCubit.state is AuthLoggedIn)
                  ? Navigator.pushNamed(context, '/profile')
                  : Navigator.pushNamed(context, '/logIn');
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
          child: Column(
            children: [
              // Container(
              //   clipBehavior: Clip.hardEdge,
              //   decoration: BoxDecoration(shape: BoxShape.circle, ),
              //   child: Image.asset(
              //     'assets/images/logo.png',
              //     width: 200,
              //     height: 200,
              //   ),
              // ),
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
                onPressed: () {}, // TODO: add functionality using app database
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
