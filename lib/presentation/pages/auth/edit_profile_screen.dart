import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/user.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_state.dart';
import 'package:miuni_entrance_project/presentation/widgets/form_input_decoration.dart';
import 'package:miuni_entrance_project/injection_container.dart';
import 'package:sizer/sizer.dart';

class EditProfileScreen extends StatelessWidget {
  final UserModel user = sl<AuthCubit>().state.user!;
  late final TextEditingController _nameController;
  late final TextEditingController _photoUrlController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;
  EditProfileScreen({super.key}) {
    _nameController = TextEditingController(text: user.name);
    _photoUrlController = TextEditingController(text: user.photoUrl);
    _emailController = TextEditingController(text: user.email);
    _phoneController = TextEditingController(text: user.phone);
    _passwordController = TextEditingController();
  }
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile", style: TextStyle(fontSize: min(7.46268656716.w, 3.43249427918.h))),
        // title: Text("Profile", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        actions: [
          IconButton(
            padding: EdgeInsets.only(right: 4.97512437811.w),
            // padding: EdgeInsets.only(right: 20),
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                final name = _nameController.text;
                final photoUrl = _photoUrlController.text;
                final email = _emailController.text;
                final phone = _phoneController.text;
                final password = _passwordController.text;
                try {
                  final authCubit = context.read<AuthCubit>();
                  if (authCubit.state is AuthLoggedIn) {
                    await authCubit.updateUserCredentials(
                      name: name,
                      photoUrl: photoUrl.isNotEmpty ? photoUrl : null,
                      email: email,
                      phoneNumber: phone,
                      password: password,
                    );
                  }
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Successfully updated profile!"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    Navigator.pop(context);
                  }
                } on FirebaseAuthException catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.redAccent.shade100,
                        content: Text("${e.message}"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                }
              }
            },
            icon: Icon(Icons.check_circle),
          ),
        ],
      ),
      backgroundColor: Theme.of(context).primaryColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.97512437811.w, vertical: 2.28832951945.h),
        // padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                SizedBox(height: 1.14416475973.h),
                // SizedBox(height: 10),
                (user.photoUrl != null
                    ? Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Image.network(
                          "${user.photoUrl}",
                          width: min(49.7512437811.w, 22.8832951945.h),
                          height: min(49.7512437811.w, 22.8832951945.h),
                          fit: BoxFit.cover,
                        ),
                      )
                    : Icon(
                        Icons.account_circle_outlined,
                        color: Theme.of(
                          context,
                        ).colorScheme.secondary.withAlpha(200),
                        size: min(49.7512437811.w, 22.8832951945.h),
                        // size: 200,
                      )),
                SizedBox(height: 2.28832951945.h),
                // SizedBox(height: 20),
                ListTile(
                  leading: Icon(Icons.person),
                  title: TextFormField(
                    controller: _nameController,
                    style: TextStyle(fontSize: min(4.4776119403.w, 2.05949656751.h)),
                    // style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.image_outlined),
                  title: TextFormField(
                    controller: _photoUrlController,
                    style: TextStyle(fontSize: min(4.4776119403.w, 2.05949656751.h)),
                    // style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
                    keyboardType: TextInputType.url,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.email_outlined),
                  title: TextFormField(
                    controller: _emailController,
                    style: TextStyle(fontSize: min(4.4776119403.w, 2.05949656751.h)),
                    // style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
                    keyboardType: TextInputType.emailAddress,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.phone),
                  title: TextFormField(
                    controller: _phoneController,
                    style: TextStyle(fontSize: min(4.4776119403.w, 2.05949656751.h)),
                    // style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
                    keyboardType: TextInputType.phone,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.lock_outline),
                  title: TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    style: TextStyle(fontSize: min(4.4776119403.w, 2.05949656751.h)),
                    // style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(
                      context: context,
                      hintText: "New Password (optional)",
                    ),
                    cursorColor: Theme.of(context).dividerColor,
                  ),
                ),
                SizedBox(height: 2.28832951945.h),
                // const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  label: Text("Cancel"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).cardColor,
                    padding: EdgeInsets.symmetric(
                      horizontal: 5.97014925373.w,
                      // horizontal: 24,
                      vertical: 1.37299771167.h,
                      // vertical: 12,
                    ),
                    textStyle: TextStyle(fontSize: min(3.98009950249.w, 1.83066361556.h)),
                    // textStyle: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
