import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/presentation/widgets/form_input_decoration.dart';

class EditProfileScreen extends StatelessWidget {
  final User user = FirebaseAuth.instance.currentUser!;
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
                  final user = FirebaseAuth.instance.currentUser!;
                  if (name != user.displayName ||
                      photoUrl != user.photoURL ||
                      user.phoneNumber != phone ||
                      user.email != email) {
                    await user.updateProfile(
                      displayName: name,
                      photoURL: photoUrl,
                    );
                    await user.verifyBeforeUpdateEmail(email);
                    await FirebaseFirestore.instance
                        .collection('users')
                        .doc(user.uid)
                        .set({
                          'name': name,
                          'email': email,
                          'photoUrl': photoUrl,
                          // 'phone': phone, // TODO: add this once the user has a phone linked to their account
                        }, SetOptions(merge: true));
                    // await user.updatePhoneNumber(phone); // TODO: make this a possibility
                  }
                  (password.isNotEmpty)
                      ? await user.updatePassword(password)
                      : null; // TODO: take this to its own screen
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
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.email),
                  title: TextFormField(
                    controller: _emailController,
                    style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.phone),
                  title: TextFormField(
                    controller: _phoneController,
                    style: TextStyle(fontSize: 18),
                    decoration: FormInputDecoration(context: context),
                    cursorColor: Theme.of(context).dividerColor,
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
