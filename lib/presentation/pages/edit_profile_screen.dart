import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_state.dart';
import 'package:miuni_entrance_project/presentation/widgets/form_input_decoration.dart';
import 'package:miuni_entrance_project/injection_container.dart';

class EditProfileScreen extends StatelessWidget {
  final User user = sl<AuthCubit>().state.user!;
  late final TextEditingController _nameController;
  late final TextEditingController _photoUrlController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;
  EditProfileScreen({super.key}) {
    _nameController = TextEditingController(text: user.displayName);
    _photoUrlController = TextEditingController(text: user.photoURL);
    _emailController = TextEditingController(text: user.email);
    _phoneController = TextEditingController(text: user.phoneNumber);
    _passwordController = TextEditingController();
  }
  final _formKey = GlobalKey<FormState>();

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
              if (_formKey.currentState!.validate()) {
                final name = _nameController.text;
                final photoUrl = _photoUrlController.text;
                final email = _emailController.text;
                final phone = _phoneController.text;
                final password = _passwordController.text;
                try {
                  if (context.mounted &&
                      context.read<AuthCubit>().state is AuthLoggedIn) {
                    await context.read<AuthCubit>().updateUserCredentials(
                      name: name,
                      photoUrl: photoUrl,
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
                    Navigator.pushReplacementNamed(
                      context,
                      '/profile',
                      arguments: true,
                    );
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
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Form(
            key: _formKey,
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
                ListTile(
                  leading: Icon(Icons.person),
                  title: TextFormField(
                    controller: _nameController,
                    style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.image_outlined),
                  title: TextFormField(
                    controller: _photoUrlController,
                    style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
                    keyboardType: TextInputType.url,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.email),
                  title: TextFormField(
                    controller: _emailController,
                    style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
                    keyboardType: TextInputType.emailAddress,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.phone),
                  title: TextFormField(
                    controller: _phoneController,
                    style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
                    keyboardType: TextInputType.phone,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.password),
                  title: TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      '/profile',
                      arguments: true,
                    );
                  },
                  label: Text("Cancel"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).cardColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    textStyle: const TextStyle(fontSize: 16),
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
