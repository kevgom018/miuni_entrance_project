import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/core/constants/strings.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_state.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_state.dart';
import 'package:miuni_entrance_project/presentation/widgets/bottom_nav_bar.dart';
import 'package:miuni_entrance_project/presentation/widgets/listing_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AuthCubit authCubit = context.read<AuthCubit>();
    return Scaffold(
      bottomNavigationBar: buildBottomNavigationBar(context, 0),
      appBar: AppBar(
        leading: IconButton(
          padding: EdgeInsets.only(left: 20, top: 5),
          onPressed: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Snacky")));
          },
          icon: Icon(Icons.search, size: 35),
        ),
        title: Text(appName, style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(
          context,
        ).colorScheme.secondary, //.withAlpha(200),
        actions: [
          IconButton(
            padding: EdgeInsets.only(right: 28),
            icon: (authCubit.state.user?.photoURL != null)
                ? Container(
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    width: 35,
                    height: 35,
                    child: Image.network("${authCubit.state.user?.photoURL}"),
                  )
                : Icon(
                    (authCubit.state is AuthLoggedIn)
                        ? Icons.account_circle_outlined
                        : Icons.login,
                    size: 35,
                  ),
            onPressed: () {
              (authCubit.state is AuthLoggedIn)
                  ? Navigator.pushNamed(context, '/profile')
                  : Navigator.pushNamed(context, '/logIn');
            },
          ),
        ],
      ),
      backgroundColor: Theme.of(context).primaryColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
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
      ),
    );
  }

  Widget _buildBody() {
    return BlocBuilder<RemoteServicesBloc, RemoteServicesState>(
      builder: (context, state) {
        if (state is RemoteServicesLoading) {
          return SizedBox(
            width: 320,
            height: 600,
            child: Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).cardColor,
              ),
            ),
          );
        } else if (state is RemoteServicesFailure) {
          return SizedBox(
            width: 320,
            height: 600,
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
          return SizedBox(
            width: 320,
            height: 600,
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
