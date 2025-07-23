import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/core/constants/strings.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_event.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/widgets/profile_button.dart';
import 'package:miuni_entrance_project/presentation/widgets/service_listings.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/chat'
          );
        },
        backgroundColor: Theme.of(context).colorScheme.secondary,
        child: Icon(Icons.chat_bubble),
      ),
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        title: Text(appName, style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(
          context,
        ).colorScheme.secondary, //.withAlpha(220),
        actions: [ProfileButton(authCubit: authCubit)],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Search",
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SearchBar(
                backgroundColor: WidgetStatePropertyAll(
                  Theme.of(context).unselectedWidgetColor,
                ),
                hintText: "Search...",
                hintStyle: WidgetStatePropertyAll(
                  TextStyle(
                    color: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.color?.withAlpha(150),
                  ),
                ),
                leading: Icon(Icons.search),
                controller: _searchController,
                onSubmitted: (value) {
                  context.read<RemoteServicesBloc>().add(
                    SearchServices(
                      field: 'name',
                      value: _searchController.text.trim(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 10),

              ServiceListings(),
            ],
          ),
        ),
      ),
    );
  }
}
