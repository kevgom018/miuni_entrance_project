import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:url_launcher/url_launcher.dart';

class ServiceDetailScreen extends StatelessWidget {
  final ServiceModel service;
  const ServiceDetailScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Details", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        actions: [
          (context.read<AuthCubit>().state.user?.uid != service.userId)
              ? IconButton(
                  padding: EdgeInsets.only(right: 28),
                  icon: const Icon(Icons.bookmark_border),
                  onPressed:
                      () {}, // TODO: add functionality to add to a hive database
                )
              : IconButton(
                  padding: EdgeInsets.only(right: 28),
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      '/editService',
                      arguments: service,
                    );
                  },
                ),
        ],
      ),
      backgroundColor: Theme.of(context).primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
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
                        Text(
                          service.name,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                        ),

                        Text(
                          service.location,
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
                          onPressed:
                              () {}, // TODO: add functionality to rate service with cubit functions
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
                          onPressed:
                              () {}, // TODO: add functionality to rate service with cubit functions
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
                    service.formatedDate(),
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
                  child: Text(
                    service.description,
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

              SizedBox(
                height: 242,
                child: GridView.count(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  shrinkWrap: true,
                  children:
                      (service.imagesUrls != null &&
                          service.imagesUrls!.isNotEmpty)
                      ? List.generate(
                          service.imagesUrls!.length,
                          (index) => Container(
                            width: 80,
                            height: 80,
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Image.network(
                              service.imagesUrls![index],
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      : List.generate(
                          6,
                          (index) => Icon(Icons.image_outlined, size: 90),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
