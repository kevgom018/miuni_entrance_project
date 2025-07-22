import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/core/constants/strings.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/widgets/profile_button.dart';

AppBar buildAppBar(BuildContext context, AuthCubit authCubit) {
  return AppBar(
    leading: IconButton(
      padding: EdgeInsets.only(left: 20, top: 5),
      onPressed: () {
        Navigator.pushNamed(context, '/search');
      },
      icon: Icon(Icons.search, size: 35),
    ),
    title: Text(appName, style: TextStyle(fontSize: 30)),
    backgroundColor: Theme.of(context).colorScheme.secondary, //.withAlpha(220),
    actions: [ProfileButton(authCubit: authCubit)],
  );
}
