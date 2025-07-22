import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/user.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_state.dart';
import 'package:url_launcher/url_launcher.dart';
// import 'package:sizer/sizer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();
    final UserModel? currUser = authCubit.state.user;
    final viewer = context.watch<UserViewerCubit>();
    if (viewer.state is UserViewerIdle) {
      Navigator.pop(context);
      return Container();
    }
    final UserModel user = (viewer.state as UserViewerActive).user!;
    final bool isCurrentUser = currUser != null && currUser.id == user.id;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          if (isCurrentUser) {
            Navigator.pushNamed(context, '/editProfile');
          } else {
            final Uri launchUri = Uri(
              scheme: 'tel',
              path: user.phone.replaceAll(RegExp(r'[\s()-]'), ''),
            );
            await launchUrl(launchUri, mode: LaunchMode.externalApplication);
          }
        },
        backgroundColor: Theme.of(context).colorScheme.secondary,
        shape: CircleBorder(),
        child: Visibility(
          visible: isCurrentUser,
          replacement: Icon(Icons.call, color: Theme.of(context).dividerColor),
          child: Icon(Icons.edit, color: Theme.of(context).dividerColor),
        ),
      ),

      appBar: AppBar(
        // title: Text("Profile", style: TextStyle(fontSize: 3.4.h)), // TODO: use this for reactive sizes
        title: Text("Profile", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        actions: [
          Visibility(
            visible: isCurrentUser,
            child: IconButton(
              padding: EdgeInsets.only(right: 20),
              onPressed: () async {
                await authCubit.logout();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Signed out"),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  Navigator.pop(context);
                }
              },
              icon: Icon(Icons.logout, size: 30),
            ),
          ),
        ],
      ),
      backgroundColor: Theme.of(context).primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 10),
              (user.photoUrl != null
                  ? Container(
                      width: 200,
                      height: 200,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: Image.network(
                        "${user.photoUrl}",
                        fit: BoxFit.cover,
                      ),
                    )
                  : Icon(
                      Icons.account_circle_outlined,
                      color: Theme.of(
                        context,
                      ).colorScheme.secondary.withAlpha(200),
                      size: 200,
                    )),
              const SizedBox(height: 20),

              Divider(),
              ListTile(
                leading: Icon(Icons.person),
                title: Text(user.name, style: TextStyle(fontSize: 18)),
                trailing: (user.verified)
                    ? Icon(Icons.verified, color: Colors.blueAccent)
                    : null,
              ),

              Divider(),
              ListTile(
                leading: Icon(Icons.email_outlined),
                title: Text(user.email, style: TextStyle(fontSize: 18)),
              ),
              Divider(),

              ListTile(
                leading: Icon(Icons.phone),
                title: Text(user.phone, style: TextStyle(fontSize: 18)),
              ),
              Divider(),

              const SizedBox(height: 10),

              Visibility(
                visible: !user.verified && isCurrentUser,
                child: TextButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      Theme.of(context).dividerColor.withAlpha(100),
                    ),
                  ),
                  onPressed: () async {
                    if (context.mounted) {
                      await authCubit.sendVerificationEmail();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Verification email sent!")),
                        );
                      }
                    }
                  },
                  child: Text(
                    "Resend verification email",
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              // TODO: add the services created by this user
            ],
          ),
        ),
      ),
    );
  }
}
