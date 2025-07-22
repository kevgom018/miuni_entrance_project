import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_state.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_event.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/service/service_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_cubit.dart';
import 'package:url_launcher/url_launcher.dart';

class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final serviceCubit = context.watch<ServiceCubit>();
    // This safeguard is for the awkward state the app is in when a service is deleted from the editing page
    if (serviceCubit.state.service == null) {
      return Container();
    }
    final ServiceModel service = serviceCubit.state.service!;
    final user = context.read<AuthCubit>().state.user;

    final savedServices = context
        .select<LocalServicesBloc, List<ServiceEntity>>((bloc) {
          final state = bloc.state;
          if (state is LocalServicesDone) {
            return state.services;
          }
          return [];
        });
    final bool saved = savedServices.any((element) => element.id == service.id);
    return Scaffold(
      appBar: AppBar(
        title: Text("Details", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        actions: [
          Visibility(
            visible: user?.id != service.userId,
            replacement: IconButton(
              padding: EdgeInsets.only(right: 28),
              icon: const Icon(Icons.edit),
              onPressed: () {
                Navigator.pushNamed(context, '/editService');
              },
            ),
            child: IconButton(
              padding: EdgeInsets.only(right: 28),
              icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
              onPressed: () {
                if (saved) {
                  context.read<LocalServicesBloc>().add(
                    RemoveService(service: service),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Service unsaved successfully'),
                      duration: Duration(milliseconds: 500),
                    ),
                  );
                } else {
                  context.read<LocalServicesBloc>().add(
                    SaveService(service: service),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Service saved successfully'),
                      duration: Duration(milliseconds: 500),
                    ),
                  );
                }
              },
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
              Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      await context.read<UserViewerCubit>().fetchAndWatchUser(
                        service.userId,
                      );
                      if (context.mounted) {
                        Navigator.pushNamed(context, '/profile');
                      }
                    },
                    child: Visibility(
                      visible: service.photoUrl != null,
                      replacement: Icon(
                        Icons.account_circle_outlined,
                        color: Theme.of(context).colorScheme.secondary,
                        size: 120,
                      ),
                      child: Container(
                        width: 120,
                        height: 120,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Image.network(
                          service.photoUrl.toString(),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 230,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              service.name,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(
                                  context,
                                ).textTheme.bodyLarge?.color,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(
                          width: 230,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              service.location,
                              style: TextStyle(
                                fontSize: 16,
                                color: Theme.of(
                                  context,
                                ).textTheme.bodyMedium?.color,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(
                          width: 230,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              service.workerName,
                              style: TextStyle(
                                fontSize: 16,
                                color: Theme.of(
                                  context,
                                ).textTheme.bodyMedium?.color,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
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
                                    fontSize: 15,
                                    color: Colors
                                        .white, // TODO: replace with corresponding text color
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Divider(),

              const SizedBox(height: 10),

              Rater(service: service),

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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Posted: ${service.formatedDate()}"),
                  const SizedBox(width: 10),
                  Flexible(
                    child: SizedBox(
                      height: 23,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          service.price,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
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
                    style: TextStyle(fontSize: 16),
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
                height: 241, // 242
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

class Rater extends StatelessWidget {
  final ServiceModel service;
  const Rater({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Rate Service: (${service.numVotes})",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.bodyLarge?.color,
          ),
        ),
        SizedBox(
          height: 50,
          width: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, index) {
              return IconButton(
                iconSize: 50,
                padding: EdgeInsets.all(0),
                onPressed: () {
                  if (service.userId !=
                      context.read<AuthCubit>().state.user?.id) {
                    context
                        .read<ServiceCubit>()
                        .rateService(service, index + 1)
                        .then((value) {
                          if (context.mounted) {
                            context.read<RemoteServicesBloc>().add(
                              const FetchServices(),
                            );
                          }
                        });
                  }
                },
                icon: Icon(
                  (index < service.stars.truncate())
                      ? Icons.star
                      : (index < service.stars)
                      ? Icons.star_half
                      : Icons.star_border,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
