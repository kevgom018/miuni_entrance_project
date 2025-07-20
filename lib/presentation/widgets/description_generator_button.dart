import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/presentation/cubits/generation/generation_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/generation/generation_state.dart';

class DescriptionGeneratorButton extends StatelessWidget {
  const DescriptionGeneratorButton({
    super.key,
    this.nameController,
    required this.generationCubit,
    required this.context,
    required this.descriptionController,
  });

  final TextEditingController? nameController;
  final GenerationCubit generationCubit;
  final BuildContext context;
  final TextEditingController descriptionController;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: generationCubit.state is GenerationIdle,
      replacement: Transform.scale(
        scale: 0.6,
        child: CircularProgressIndicator(
          color: Theme.of(context).colorScheme.secondary.withAlpha(200),
          strokeWidth: 10,
          year2023: false,
        ),
      ),
      child: IconButton(
        onPressed: () async {
          // TODO: add support for updating (not just generating) the description from the `Create Service` screen
          if (nameController != null && nameController!.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Please enter a service name first'),
              ),
            );
            return;
          } else if (nameController == null &&
              descriptionController.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('The previous description is empty'),
              ),
            );
            return;
          }

          if (nameController == null) {
            generationCubit.updateDescription(descriptionController.text);
          } else {
            generationCubit.generateDescription(nameController!.text);
          }
        },
        icon: Icon(Icons.auto_awesome),
      ),
    );
  }
}
