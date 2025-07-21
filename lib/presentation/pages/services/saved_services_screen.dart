import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_state.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/widgets/app_bar.dart';
import 'package:miuni_entrance_project/presentation/widgets/bottom_nav_bar.dart';
import 'package:miuni_entrance_project/presentation/widgets/listing_card.dart';

class SavedServicesScreen extends StatelessWidget {
  const SavedServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ServiceEntity> services = context
        .watch<LocalServicesBloc>()
        .state
        .services;
    AuthCubit authCubit = context.watch<AuthCubit>();
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: buildAppBar(context, authCubit),
      bottomNavigationBar: buildBottomNavigationBar(context, 2),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Saved",
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              _buildBody(services),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(List<ServiceEntity> services) {
    return BlocBuilder<LocalServicesBloc, LocalServicesState>(
      builder: (context, state) {
        if (state is LocalServicesLoading) {
          return Flexible(
            child: Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).cardColor,
              ),
            ),
          );
        } else if (state is LocalServicesError) {
          return Flexible(
            child: Center(
              child: IconButton(
                onPressed: () {
                  context.read<LocalServicesBloc>().add(GetSavedServices());
                },
                icon: Icon(Icons.refresh, color: Theme.of(context).cardColor),
              ),
            ),
          );
        } else if (state is LocalServicesDone) {
          if (services.isEmpty) {
            return Flexible(
              child: Center(
                child: Text(
                  "No saved services",
                  style: TextStyle(
                    color: Theme.of(context).cardColor,
                    fontSize: 20,
                  ),
                ),
              ),
            );
          }
          return Flexible(
            child: ListView.builder(
              itemCount: services.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Dismissible(
                    key: Key(services[index].id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      color: Colors.redAccent,
                      child: Icon(Icons.delete),
                    ),
                    onDismissed: (direction) {
                      context.read<LocalServicesBloc>().add(
                        RemoveService(
                          service: ServiceModel.fromEntity(services[index]),
                        ),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Service unsaved successfully'),
                          duration: Duration(milliseconds: 500),
                        ),
                      );
                    },
                    child: ListingCard(
                      service: ServiceModel.fromEntity(services[index]),
                      saved: true,
                    ),
                  ),
                );
              },
            ),
          );
        }

        return const Center(
          child: Text(
            "Something went wrong. Contact Support.",
            style: TextStyle(color: Colors.red),
          ),
        );
      },
    );
  }
}
