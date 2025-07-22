import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/data/models/user.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_event.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_state.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/user_viewer/user_viewer_state.dart';
import 'package:miuni_entrance_project/presentation/widgets/compact_listing_card.dart';
import 'package:url_launcher/url_launcher.dart';
// import 'package:sizer/sizer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();
    final UserModel? currUser = authCubit.state.user;
    final viewer = context.watch<UserViewerCubit>();
    if (viewer.state is UserViewerIdle) {
      Navigator.pop(context);
      return Container();
    }
    final UserModel user = (viewer.state as UserViewerActive).user!;
    final bool isCurrentUser = currUser != null && currUser.id == user.id;

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: (isCurrentUser)
          ? FloatingActionButton(
              onPressed: () {
                Navigator.pushNamed(context, '/editProfile');
              },
              backgroundColor: Theme.of(context).colorScheme.secondary,
              shape: CircleBorder(),
              child: Icon(Icons.edit, color: Theme.of(context).dividerColor),
            )
          : null,

      appBar: AppBar(
        // title: Text("Profile", style: TextStyle(fontSize: 3.4.h)), // TODO: use this for reactive sizes
        title: Text("Profile", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        actions: [
          Visibility(
            visible: isCurrentUser,
            replacement: IconButton(
              padding: EdgeInsets.only(right: 20),
              onPressed: () async {
                final Uri launchUri = Uri(
                  scheme: 'tel',
                  path: user.phone.replaceAll(RegExp(r'[\s()-]'), ''),
                );
                await launchUrl(
                  launchUri,
                  mode: LaunchMode.externalApplication,
                );
              },
              icon: Icon(Icons.call, size: 30),
            ),
            child: IconButton(
              padding: EdgeInsets.only(right: 20),
              onPressed: () async {
                await authCubit.logout();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Signed out"),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  Navigator.pop(context);
                }
              },
              icon: Icon(Icons.logout, size: 30),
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
              const SizedBox(height: 10),
              (user.photoUrl != null
                  ? Container(
                      width: 200,
                      height: 200,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: Image.network(
                        "${user.photoUrl}",
                        fit: BoxFit.cover,
                      ),
                    )
                  : Icon(
                      Icons.account_circle_outlined,
                      color: Theme.of(
                        context,
                      ).colorScheme.secondary.withAlpha(200),
                      size: 200,
                    )),
              const SizedBox(height: 20),

              Divider(),
              ListTile(
                leading: Icon(Icons.person),
                title: Text(user.name, style: TextStyle(fontSize: 18)),
                trailing: (user.verified)
                    ? Icon(Icons.verified, color: Colors.blueAccent)
                    : null,
              ),

              Divider(),
              ListTile(
                leading: Icon(Icons.email_outlined),
                title: Text(user.email, style: TextStyle(fontSize: 18)),
              ),
              Divider(),

              ListTile(
                leading: Icon(Icons.phone),
                title: Text(user.phone, style: TextStyle(fontSize: 18)),
              ),
              Divider(),

              const SizedBox(height: 10),

              Visibility(
                visible: !user.verified && isCurrentUser,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: TextButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Theme.of(context).dividerColor.withAlpha(100),
                      ),
                    ),
                    onPressed: () async {
                      if (context.mounted) {
                        await authCubit.sendVerificationEmail();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Verification email sent!")),
                          );
                        }
                      }
                    },
                    child: Text(
                      "Resend verification email",
                      style: TextStyle(
                        color: Theme.of(context).textTheme.bodyLarge!.color,
                      ),
                    ),
                  ),
                ),
              ),

              MyServicesSection(user: user),
              const SizedBox(height: 5),
            ],
          ),
        ),
      ),
    );
  }
}

class MyServicesSection extends StatefulWidget {
  final UserModel user;
  const MyServicesSection({super.key, required this.user});

  @override
  State<MyServicesSection> createState() => _MyServicesSectionState();
}

class _MyServicesSectionState extends State<MyServicesSection> {
  @override
  void initState() {
    context.read<RemoteServicesBloc>().add(
      SearchServices(field: 'userId', value: widget.user.id),
    );
    super.initState();
  }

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
                  context.read<RemoteServicesBloc>().add(
                    SearchServices(field: 'userId', value: widget.user.id),
                  );
                },
                icon: Icon(Icons.refresh, color: Theme.of(context).cardColor),
              ),
            ),
          );
        } else if (state is RemoteServicesSuccess) {
          return Flexible(
            child: RefreshIndicator(
              backgroundColor: Colors.transparent,
              color: Theme.of(context).colorScheme.secondary,
              elevation: 0,
              onRefresh: () async {
                context.read<RemoteServicesBloc>().add(
                  SearchServices(field: 'userId', value: widget.user.id),
                );
              },
              child: SizedBox(
                height: 242,
                child: GridView.count(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  shrinkWrap: true,
                  children: List.generate(
                    state.services!.length,
                    (index) => Container(
                      width: 80,
                      height: 80,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: CompactListingCard(
                        service: ServiceModel.fromEntity(
                          state.services![index],
                        ),
                      ),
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
