import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/domain/entities/service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/local/local_services_state.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_state.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/widgets/app_bar.dart';
import 'package:miuni_entrance_project/presentation/widgets/bottom_nav_bar.dart';
import 'package:miuni_entrance_project/presentation/widgets/listing_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AuthCubit authCubit = context.watch<AuthCubit>();
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: buildAppBar(context, authCubit),
      bottomNavigationBar: buildBottomNavigationBar(context, 0),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Top Hits",
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              _buildBody(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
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
                  context.read<RemoteServicesBloc>().add(FetchServices());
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
                physics: const AlwaysScrollableScrollPhysics(),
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
