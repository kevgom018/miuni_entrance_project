import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/core/constants/strings.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_state.dart';
import 'package:miuni_entrance_project/presentation/widgets/bottom_nav_bar.dart';
import 'package:miuni_entrance_project/presentation/widgets/listing_card.dart';

class SavedServicesScreen extends StatelessWidget {
  final List services;
  const SavedServicesScreen({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    AuthCubit authCubit = context.read<AuthCubit>();
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      bottomNavigationBar: buildBottomNavigationBar(context, 2),
      appBar: AppBar(
        leading: IconButton(
          padding: EdgeInsets.only(left: 20, top: 5),
          onPressed: () {},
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
      body: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: Center(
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

              SizedBox(
                width: 320,
                height: 600,
                child: ListView.builder(
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: ListingCard(service: services[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
