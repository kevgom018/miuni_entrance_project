import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_state.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_state.dart';
import 'package:miuni_entrance_project/presentation/widgets/listing_card.dart';

class ServiceListings extends StatelessWidget {
  const ServiceListings({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemoteServicesBloc, RemoteServicesState>(
      builder: (context, state) {
        if (state is RemoteServicesLoading) {
          return Flexible(
            child: Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).cardColor,
              ),
            ),
          );
        } else if (state is RemoteServicesFailure) {
          return Flexible(
            child: Center(
              child: IconButton(
                onPressed: () {
                  context.read<RemoteServicesBloc>().add(const FetchServices());
                },
                icon: Icon(Icons.refresh, color: Theme.of(context).cardColor),
              ),
            ),
          );
        } else if (state is RemoteServicesSuccess) {
          final savedServices = context
              .select<LocalServicesBloc, List<ServiceEntity>>((bloc) {
                final state = bloc.state;
                if (state is LocalServicesDone) {
                  return state.services;
                }
                return [];
              });
          return Flexible(
            child: RefreshIndicator(
              backgroundColor: Colors.transparent,
              color: Theme.of(context).colorScheme.secondary,
              elevation: 0,
              onRefresh: () async {
                context.read<RemoteServicesBloc>().add(FetchServices());
              },
              child: ListView.builder(
                itemCount: state.services!.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: ListingCard(
                    service: ServiceModel.fromEntity(state.services![index]),
                    saved: savedServices.any(
                      (element) => element.id == state.services![index].id,
                    ),
                  ),
                ),
              ),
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
