import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/presentation/widgets/bottom_nav_bar.dart';
import 'package:miuni_entrance_project/presentation/widgets/form_input_decoration.dart';

class CreateServiceScreen extends StatelessWidget {
  CreateServiceScreen({super.key});

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _imagesUrlsController = TextEditingController();
  late final ServiceModel service;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: buildBottomNavigationBar(context, 1),
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        title: Text("Create Service", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 16),
                TextFormField(
                  cursorColor: Theme.of(context).dividerColor,
                  controller: _nameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a service name';
                    }
                    return null;
                  },
                  decoration: FormInputDecoration(
                    context: context,
                    labelText: 'Service Name',
                    hintText: 'Enter the service name',
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  cursorColor: Theme.of(context).dividerColor,
                  controller: _descriptionController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a service description';
                    }
                    return null;
                  },
                  decoration: FormInputDecoration(
                    context: context,
                    labelText: 'Description',
                    hintText: 'Describe the service',
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  cursorColor: Theme.of(context).dividerColor,
                  controller: _locationController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a service location';
                    }
                    return null;
                  },
                  decoration: FormInputDecoration(
                    context: context,
                    labelText: 'Location',
                    hintText: 'Where is the service offered?',
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  cursorColor: Theme.of(context).dividerColor,
                  controller: _imagesUrlsController,
                  decoration: FormInputDecoration(
                    context: context,
                    labelText: 'Images URLs',
                    hintText:
                        'http://pic1@example.com , http://pic2@example.com, ...',
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () async {
                    if (FirebaseAuth.instance.currentUser == null) {
                      Navigator.of(context).pushNamed('/logIn');
                    }

                    final name = _nameController.text;
                    final description = _descriptionController.text;
                    final location = _locationController.text;
                    final imagesUrls = _imagesUrlsController.text
                        .replaceAll(RegExp(r'[\s"]'), '')
                        .split(',');

                    if (_formKey.currentState!.validate()) {
                      await FirebaseFirestore.instance
                          .collection('services')
                          .add({
                            'name': name,
                            'description': description,
                            'location': location,
                            'imagesUrls': (imagesUrls[0] == "")
                                ? null
                                : imagesUrls,
                            'userId': FirebaseAuth.instance.currentUser!.uid,
                            'datePosted': DateTime.now(),
                            'stars': 0,
                          });
                      if (context.mounted) {
                        Navigator.pushReplacementNamed(context, '/');
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.secondary.withAlpha(200),
                  ),
                  child: const Text(
                    'Create Service',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent.shade200,
                  ),
                  child: const Text('Cancel', style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
