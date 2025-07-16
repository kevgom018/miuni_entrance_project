import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/presentation/widgets/form_input_decoration.dart';
import 'package:url_launcher/url_launcher.dart';

class EditServiceScreen extends StatelessWidget {
  final ServiceModel service;
  late final TextEditingController _nameController;
  late final TextEditingController _locationController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _imagesUrlsController;

  EditServiceScreen({super.key, required this.service}) {
    _nameController = TextEditingController(text: service.name);
    _locationController = TextEditingController(text: service.location);
    _descriptionController = TextEditingController(text: service.description);
    _imagesUrlsController = TextEditingController(
      text: service.imagesUrls?.join(", "),
    );
  }
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Service", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        actions: [
          IconButton(
            padding: EdgeInsets.only(right: 28),
            icon: const Icon(Icons.check_circle),
            onPressed: () async {
              final name = _nameController.text;
              final location = _locationController.text;
              final description = _descriptionController.text;
              final imagesUrls = _imagesUrlsController.text
                  .replaceAll(RegExp(r'[\s"]'), "")
                  .split(",");
              final date = DateTime.now();
              final updatedData = {
                'name': name,
                'description': description,
                'location': location,
                'imagesUrls': (imagesUrls[0] == "") ? null : imagesUrls,
                'datePosted': date,
              };
              if (_formKey.currentState!.validate()) {
                await FirebaseFirestore.instance
                    .collection('services')
                    .doc(service.id)
                    .set(updatedData, SetOptions(merge: true));
              }
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Service updated successfully')),
                );
                Navigator.pushReplacementNamed(
                  context,
                  '/serviceDetails',
                  arguments: {
                    'fade': true,
                    'service': ServiceModel.fromJson(
                      service.toJson()..addAll(
                        updatedData..addAll({
                          'workerName': service.workerName,
                          'photoUrl': service.photoUrl,
                          'datePosted': Timestamp.fromDate(date),
                        }),
                      ),
                    ),
                  },
                );
              }
            },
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
                Row(
                  children: [
                    (service.photoUrl != null
                        ? Container(
                            width: 120,
                            height: 120,
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(shape: BoxShape.circle),
                            child: Image.network(
                              service.photoUrl!,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Icon(
                            Icons.account_circle_outlined,
                            color: Theme.of(
                              context,
                            ).colorScheme.secondary.withAlpha(200),
                            size: 120,
                          )),
                    Padding(
                      padding: const EdgeInsets.only(left: 12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormField(
                            controller: _nameController,
                            decoration: FormInputDecoration(
                              constraints: BoxConstraints(
                                maxWidth: 220,
                                maxHeight: 55,
                              ),
                              isCollapsed: true,
                              context: context,
                            ),
                            cursorColor: Theme.of(context).dividerColor,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyLarge?.color,
                            ),
                          ),

                          TextFormField(
                            controller: _locationController,
                            decoration: FormInputDecoration(
                              constraints: BoxConstraints(
                                maxWidth: 220,
                                maxHeight: 55,
                              ),
                              isCollapsed: true,
                              context: context,
                            ),
                            cursorColor: Theme.of(context).dividerColor,
                            style: TextStyle(
                              fontSize: 16,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.color,
                            ),
                          ),

                          Text(
                            service.workerName,
                            style: TextStyle(
                              fontSize: 16,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.color,
                            ),
                          ),

                          const SizedBox(height: 10),

                          SizedBox(
                            width: 150,
                            height: 50,
                            child: TextButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(
                                  Theme.of(
                                    context,
                                  ).colorScheme.secondary.withAlpha(200),
                                ),
                              ),
                              onPressed: () async {
                                final Uri launchUri = Uri(
                                  scheme: 'tel',
                                  path: service.contactNumber.replaceAll(
                                    RegExp(r'[\s()-]'),
                                    '',
                                  ),
                                );
                                await launchUrl(
                                  launchUri,
                                  mode: LaunchMode.externalApplication,
                                );
                              },
                              child: Text(
                                " Contact Worker ",
                                style: TextStyle(
                                  color: Colors
                                      .white, // TODO: replace with corresponding text color
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Divider(),

                const SizedBox(height: 10),

                Text(
                  "Rate Service:",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 50,
                      width: service.stars * 250 / 5,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: service.stars,
                        itemBuilder: (context, index) {
                          return IconButton(
                            iconSize: 50,
                            padding: EdgeInsets.all(0),
                            onPressed: () {},
                            icon: Icon(
                              Icons.star,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      height: 50,
                      width: (5 - service.stars) * 250 / 5,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 5 - service.stars,
                        itemBuilder: (context, index) {
                          return IconButton(
                            iconSize: 50,
                            padding: EdgeInsets.all(0),
                            onPressed: () {},
                            icon: Icon(
                              Icons.star_border,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Text(
                      "Description:",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                  ],
                ),

                Row(
                  children: [
                    Text(
                      service.datePosted,
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                SizedBox(
                  height: 70,
                  child: SingleChildScrollView(
                    child: TextFormField(
                      controller: _descriptionController,
                      maxLines: 2,
                      decoration: FormInputDecoration(
                        isCollapsed: true,
                        context: context,
                      ),
                      cursorColor: Theme.of(context).dividerColor,
                      style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Text(
                      "Images:",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: _imagesUrlsController,
                  maxLines: 7,
                  decoration: FormInputDecoration(
                    isCollapsed: true,
                    context: context,
                  ),
                  cursorColor: Theme.of(context).dividerColor,
                ),
                const SizedBox(height: 20),

                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                  onPressed: () async {
                    await FirebaseFirestore.instance
                        .collection('services')
                        .doc(service.id)
                        .delete();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Service deleted successfully')),
                      );
                      Navigator.pushReplacementNamed(context, '/');
                    }
                  },
                  child: SizedBox(
                    width: 100,
                    height: 20,
                    child: Center(
                      child: Text(
                        "Delete",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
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
