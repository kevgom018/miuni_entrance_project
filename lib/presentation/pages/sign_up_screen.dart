import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/presentation/widgets/form_input_decoration.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        title: Text("Sign Up", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
      body: Center(child: SignUpForm()),
    );
  }
}

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _photoUrlController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 16.0,
        right: 16,
        top: 16,
        bottom: 50,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 150,
                  height: 150,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                cursorColor: Theme.of(context).dividerColor,
                controller: _nameController,
                decoration: FormInputDecoration(
                  context: context,
                  labelText: 'Name',
                  hintText: 'First Last',
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter your name'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                cursorColor: Theme.of(context).dividerColor,
                controller: _emailController,
                decoration: FormInputDecoration(
                  context: context,
                  labelText: 'Email',
                  hintText: 'Enter your email',
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter your email'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                cursorColor: Theme.of(context).dividerColor,
                controller: _phoneController,
                decoration: FormInputDecoration(
                  context: context,
                  labelText: 'Phone Number',
                  hintText: '+1 123-456-7890',
                ),
                keyboardType: TextInputType.phone,
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter your phone number'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                cursorColor: Theme.of(context).dividerColor,
                controller: _passwordController,
                decoration: FormInputDecoration(
                  context: context,
                  labelText: 'Password',
                  hintText: 'Enter a password',
                ),
                obscureText: true,
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter a password'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                cursorColor: Theme.of(context).dividerColor,
                controller: _photoUrlController,
                decoration: FormInputDecoration(
                  context: context,
                  labelText: 'Photo URL',
                  hintText: 'https://example.com/images/2',
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final name = _nameController.text;
                    final email = _emailController.text;
                    final phone = _phoneController.text;
                    final password = _passwordController.text;
                    final photoUrl = _photoUrlController.text;
                    try {
                      await FirebaseAuth.instance
                          .createUserWithEmailAndPassword(
                            email: email,
                            password: password,
                          );
                      final user = FirebaseAuth.instance.currentUser!;
                      await user.sendEmailVerification();
                      // await FirebaseAuth.instance.currentUser?.linkWithPhoneNumber(phone); // TODO: add support for this line
                      await user.updateDisplayName(name);
                      await user.updatePhotoURL(photoUrl);
                      await FirebaseFirestore.instance
                          .collection('users')
                          .doc(user.uid)
                          .set({
                            'name': name,
                            'email': email,
                            'phone': phone,
                            'photoUrl': (photoUrl.isNotEmpty) ? photoUrl : null,
                          }, SetOptions(merge: true));
                    } on FirebaseAuthException catch (e) {
                      if (context.mounted) {
                        if (e.code == 'invalid-email') {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.redAccent,
                              content: Text('Email is invalid.'),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.redAccent.shade100,
                              content: Text(
                                'Something went wrong: ${e.code} ${e.message}',
                              ),
                            ),
                          );
                        }
                      }
                    }
                    if (context.mounted &&
                        FirebaseAuth.instance.currentUser != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Signed Up successfully!\nPlease check your email to verify it.',
                          ),
                        ),
                      );
                      Navigator.pop(context);
                    }
                  }
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    Theme.of(context).colorScheme.secondary,
                  ),
                ),
                child: Text('Sign Up', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.grey),
                ),
                child: Text('Cancel', style: TextStyle(fontSize: 18)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/logIn');
                    },
                    child: Text(
                      'Login',
                      style: TextStyle(
                        color: Theme.of(context).textTheme.bodyLarge!.color,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
