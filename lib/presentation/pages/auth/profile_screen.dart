import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/injection_container.dart';

class ProfileScreen extends StatelessWidget {
  final User user = sl<AuthCubit>().state.user!;
  // TODO: update this so that it receives the user to be viewed as a param but still uses the current user for editing capabilities
  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        actions: [
          IconButton(
            padding: EdgeInsets.only(right: 20),
            onPressed: () async {
              await context.read<AuthCubit>().logout();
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
        ],
      ),
      backgroundColor: Theme.of(context).primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 10),
              (user.photoURL != null
                  ? Container(
                      width: 200,
                      height: 200,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: Image.network(
                        "${user.photoURL}",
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
                title: Text(
                  user.displayName ?? "No display name",
                  style: TextStyle(fontSize: 18),
                ),
                trailing: (user.emailVerified)
                    ? Icon(Icons.verified, color: Colors.blueAccent)
                    : null,
              ),

              Divider(),
              ListTile(
                leading: Icon(Icons.email),
                title: Text(
                  user.email ?? "No email",
                  style: TextStyle(fontSize: 18),
                ),
              ),
              Divider(),

              ListTile(
                leading: Icon(Icons.phone),
                title: Text(
                  user.phoneNumber ?? "No phone number",
                  style: TextStyle(fontSize: 18),
                ),
              ),
              Divider(),

              const SizedBox(height: 10),
              (!user.emailVerified)
                  ? TextButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.grey),
                      ),
                      onPressed: () async {
                        if (context.mounted) {
                          await context
                              .read<AuthCubit>()
                              .sendVerificationEmail();
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Verification email sent!"),
                              ),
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
                    )
                  : SizedBox(),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/editProfile');
                },
                icon: Icon(Icons.edit),
                label: Text("Edit Profile"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
              // TODO: add the services created by this user
            ],
          ),
        ),
      ),
    );
  }
}
