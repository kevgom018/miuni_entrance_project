import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_event.dart';
import 'package:miuni_entrance_project/presentation/cubits/service/service_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_cubit.dart';

class ListingCard extends StatelessWidget {
  final ServiceModel service;
  final bool saved;
  const ListingCard({super.key, required this.service, this.saved = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<ServiceCubit>().viewService(service);
        Navigator.pushNamed(context, '/serviceDetails');
      },
      child: Container(
        height: 200,
        // width: 300,
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        height: 25,
                        width: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 5,
                          itemBuilder: (context, index) {
                            return Icon(
                              (index < service.stars.truncate())
                                  ? Icons.star
                                  : (index < service.stars)
                                  ? Icons.star_half
                                  : Icons.star_border,
                              color: Theme.of(context)
                                  .colorScheme
                                  .primary, // TODO: replace with corresponding color from theme
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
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
                    child: Icon(
                      saved ? Icons.bookmark : Icons.bookmark_border,
                      color: Theme.of(context)
                          .colorScheme
                          .primary, // TODO: replace with corresponding color from theme
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Text(
                service.name,
                style: TextStyle(
                  color: Theme.of(context)
                      .colorScheme
                      .primary, // TODO: replace with corresponding color from theme
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                service.location,
                style: TextStyle(
                  color: Theme.of(context)
                      .colorScheme
                      .primary, // TODO: replace with corresponding color from theme
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 20),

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
                        color: Theme.of(context)
                            .colorScheme
                            .primary, // TODO: replace with corresponding color from theme
                        size: 35,
                      ),
                      child: Container(
                        width: 35,
                        height: 35,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Image.network(
                          service.photoUrl.toString(),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service.workerName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary.withAlpha(
                            150,
                          ), // TODO: replace with corresponding color from theme
                        ),
                      ),
                      Text(
                        service.formatedDate(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary.withAlpha(
                            100,
                          ), // TODO: replace with corresponding color from theme
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  Text(
                    service.price,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor.withAlpha(200),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
