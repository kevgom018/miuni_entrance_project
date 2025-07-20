import 'package:flutter/material.dart';
import 'package:flutter_ai_toolkit/flutter_ai_toolkit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_state.dart';
import 'package:miuni_entrance_project/presentation/cubits/generation/generation_cubit.dart';

// This is a temporary CHAT screen for experimentation which should be soon converted to a real search screen
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    final generationCubit = context.watch<GenerationCubit>();
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text("Search", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(
          context,
        ).colorScheme.secondary, //.withAlpha(220),
        actions: [
          IconButton(
            padding: EdgeInsets.only(right: 28),
            icon: Visibility(
              visible: authCubit.state.user?.photoURL != null,
              replacement: Icon(
                (authCubit.state is AuthLoggedIn)
                    ? Icons.account_circle_outlined
                    : Icons.login,
                size: 35,
              ),
              child: Container(
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                ),
                width: 35,
                height: 35,
                child: Image.network("${authCubit.state.user?.photoURL}"),
              ),
            ),
            onPressed: () {
              (authCubit.state is AuthLoggedIn)
                  ? Navigator.pushNamed(context, '/profile')
                  : Navigator.pushNamed(context, '/logIn');
            },
          ),
        ],
      ),
      // body: const Center(
      //   child: Text('Search Screen'),
      // )
      body: Padding(
        padding: const EdgeInsets.only(bottom: 30.0),
        child: LlmChatView(
          provider: FirebaseProvider(model: generationCubit.model),
          style: LlmChatViewStyle(
            backgroundColor: Theme.of(context).primaryColor,
            chatInputStyle: ChatInputStyle(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.shade300, width: 3),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
