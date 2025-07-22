import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/user.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_state.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_cubit.dart';

class ProfileButton extends StatelessWidget {
  const ProfileButton({super.key, required this.authCubit});

  final AuthCubit authCubit;

  @override
  Widget build(BuildContext context) {
    final UserModel? user = authCubit.state.user;
    return IconButton(
      padding: EdgeInsets.only(right: 28),
      icon: Visibility(
        visible: user?.photoUrl != null,
        replacement: Icon(
          (authCubit.state is AuthLoggedIn)
              ? Icons.account_circle_outlined
              : Icons.login,
          size: 35,
        ),
        child: Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(50)),
          width: 35,
          height: 35,
          child: Image.network("${user?.photoUrl}"),
        ),
      ),
      onPressed: () async {
        if (authCubit.state is AuthLoggedIn) {
          context.read<UserViewerCubit>().watchUser(user!);
          Navigator.pushNamed(context, '/profile');
        } else {
          Navigator.pushNamed(context, '/logIn');
        }
      },
    );
  }
}
