import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_services_event.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/authentication/auth_state.dart';
import 'package:miuni_entrance_project/presentation/cubits/generation/generation_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/generation/generation_state.dart';
import 'package:miuni_entrance_project/presentation/cubits/service/service_cubit.dart';
import 'package:miuni_entrance_project/presentation/widgets/app_bar.dart';
import 'package:miuni_entrance_project/presentation/widgets/bottom_nav_bar.dart';
import 'package:miuni_entrance_project/presentation/widgets/description_generator_button.dart';
import 'package:miuni_entrance_project/presentation/widgets/drop_down_entry.dart';
import 'package:miuni_entrance_project/presentation/widgets/form_input_decoration.dart';

class CreateServiceScreen extends StatefulWidget {
  const CreateServiceScreen({super.key});

  @override
  State<CreateServiceScreen> createState() => _CreateServiceScreenState();
}

class _CreateServiceScreenState extends State<CreateServiceScreen> {
  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _descriptionController = TextEditingController();

  final TextEditingController _locationController = TextEditingController();

  final TextEditingController _imagesUrlsController = TextEditingController();

  final TextEditingController _priceUnitController = TextEditingController(
    text: '\$',
  );

  final TextEditingController _paymentRateController = TextEditingController();

  final TextEditingController _paymentRateTypeController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    GenerationCubit generationCubit = context.watch<GenerationCubit>();
    AuthCubit authCubit = context.watch<AuthCubit>();
    return Scaffold(
      bottomNavigationBar: buildBottomNavigationBar(context, 1),
      backgroundColor: Theme.of(context).primaryColor,
      appBar: buildAppBar(context, authCubit),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 40.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "Create Service",
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    onChanged: (value) {
                      setState(() {});
                    },
                    cursorColor: Theme.of(context).dividerColor,
                    controller: _nameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a service name';
                      }
                      return null;
                    },
                    decoration: FormInputDecoration(
                      context: context,
                      labelText: 'Service Name',
                      hintText: 'Enter the service name',
                      prefixIcon: Icon(Icons.label_outline),
                    ),
                  ),
                  const SizedBox(height: 16),
                  BlocListener<GenerationCubit, GenerationState>(
                    listener: (context, state) {
                      if (state is GenerationActive) {
                        _descriptionController.text = state.text;
                      }
                    },
                    child: TextFormField(
                      cursorColor: Theme.of(context).dividerColor,
                      controller: _descriptionController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a service description';
                        }
                        return null;
                      },
                      decoration: FormInputDecoration(
                        context: context,
                        labelText: 'Description',
                        hintText: 'Describe the service or ->',
                        prefixIcon: Icon(Icons.description_outlined),
                        suffixIcon: DescriptionGeneratorButton(
                          nameController: _nameController,
                          generationCubit: generationCubit,
                          context: context,
                          descriptionController: _descriptionController,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    cursorColor: Theme.of(context).dividerColor,
                    controller: _locationController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a service location';
                      }
                      return null;
                    },
                    decoration: FormInputDecoration(
                      context: context,
                      labelText: 'Location',
                      hintText: 'Where is the service offered?',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  DropdownMenu(
                    trailingIcon: Icon(Icons.keyboard_arrow_down),
                    selectedTrailingIcon: Icon(Icons.keyboard_arrow_up),
                    inputDecorationTheme: InputDecorationTheme(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    menuStyle: MenuStyle(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                      alignment: Alignment.topCenter,
                    ),
                    width: double.infinity,
                    onSelected: (value) {
                      setState(() {
                        _paymentRateTypeController.text = value.toString();
                      });
                    },
                    controller: _paymentRateTypeController,
                    label: const Text('Billing Rate'),
                    leadingIcon: Icon(Icons.watch_later_outlined),
                    dropdownMenuEntries: [
                      DropdownEntry(value: 'Hourly', label: 'Hourly'),
                      DropdownEntry(value: 'Daily', label: 'Daily'),
                      DropdownEntry(value: 'Weekly', label: 'Weekly'),
                      DropdownEntry(value: 'Monthly', label: 'Monthly'),
                      DropdownEntry(value: 'Service', label: 'Per Service'),
                      DropdownEntry(value: 'Custom', label: 'Custom'),
                    ],
                  ),

                  Visibility(
                    visible: _paymentRateTypeController.text != 'Custom',
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        TextFormField(
                          enabled: _paymentRateTypeController.text.isNotEmpty,
                          keyboardType: TextInputType.number,
                          cursorColor: Theme.of(context).dividerColor,
                          controller: _paymentRateController,
                          decoration: FormInputDecoration(
                            // prefixIcon: Icon(Icons.monetization_on_outlined),
                            prefixIcon: SizedBox(
                              width: 0,
                              height: 56,
                              child: DropdownMenu(
                                menuStyle: MenuStyle(
                                  shape: WidgetStatePropertyAll(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                  ),
                                  alignment: Alignment.topRight,
                                ),
                                textStyle: TextStyle(color: Colors.transparent),
                                trailingIcon: Text(
                                  _priceUnitController.text,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                    color:
                                        _paymentRateTypeController
                                            .text
                                            .isNotEmpty
                                        ? Theme.of(context).iconTheme.color
                                        : Theme.of(context).disabledColor,
                                  ),
                                ),
                                controller: _priceUnitController,
                                onSelected: (value) {
                                  setState(() {
                                    _priceUnitController.text = value!;
                                  });
                                },
                                dropdownMenuEntries: [
                                  DropdownEntry(value: '\$', label: '\$'),
                                  DropdownEntry(value: '€', label: '€'),
                                  DropdownEntry(value: '£', label: '£'),
                                  DropdownEntry(value: '¥', label: '¥'),
                                  DropdownEntry(value: '₱', label: '₱'),
                                  DropdownEntry(value: '₹', label: '₹'),
                                  DropdownEntry(value: '₩', label: '₩'),
                                ],
                                inputDecorationTheme:
                                    const InputDecorationTheme(
                                      border: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      errorBorder: InputBorder.none,
                                      disabledBorder: InputBorder.none,
                                      contentPadding: EdgeInsets.zero,
                                    ),
                                enabled:
                                    _paymentRateTypeController.text.isNotEmpty,
                              ),
                            ),
                            context: context,
                            hintText: '25.00',
                            label: Text(
                              "${_paymentRateTypeController.text} Price",
                              style: TextStyle(
                                color:
                                    _paymentRateTypeController.text.isNotEmpty
                                    ? Theme.of(context).iconTheme.color
                                    : Theme.of(context).disabledColor,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null ||
                                value.isEmpty ||
                                double.tryParse(value) == null) {
                              return 'Please enter a valid payment rate';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  TextFormField(
                    cursorColor: Theme.of(context).dividerColor,
                    controller: _imagesUrlsController,
                    decoration: FormInputDecoration(
                      context: context,
                      labelText: 'Images URLs',
                      hintText:
                          'http://pic1@example.com , http://pic2@example.com, ...',
                      prefixIcon: Icon(Icons.image_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      if (authCubit.state is AuthLoggedOut) {
                        Navigator.of(context).pushNamed('/logIn');
                        return;
                      }

                      if (generationCubit.state is! GenerationIdle) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Please wait for the generation to finish.',
                            ),
                          ),
                        );
                        return;
                      }

                      if (!_formKey.currentState!.validate()) return;

                      final Map<String, String> rateTypeChanger = {
                        'Hourly': "hr",
                        'Daily': "day",
                        'Weekly': "week",
                        'Monthly': "month",
                        'Service': "Per Service",
                        'Custom': "Custom Prices",
                      };

                      final name = _nameController.text;
                      final description = _descriptionController.text;
                      final location = _locationController.text;
                      final priceUnit = _priceUnitController.text;
                      final paymentRate = _paymentRateController.text;
                      final paymentRateType =
                          rateTypeChanger[_paymentRateTypeController.text];
                      late final String price;
                      final imagesUrls = _imagesUrlsController.text
                          .replaceAll(RegExp(r'[\s"]'), '')
                          .split(',');

                      if (paymentRateType == "Custom Prices") {
                        price = "Custom Prices";
                      } else if (paymentRateType == "Per Service") {
                        price = "$priceUnit$paymentRate $paymentRateType";
                      } else {
                        price = "$priceUnit$paymentRate / $paymentRateType";
                      }

                      context
                          .read<ServiceCubit>()
                          .createService(
                            ServiceModel.fromJson({
                              'name': name,
                              'description': description,
                              'location': location,
                              'price': price,
                              'imagesUrls': (imagesUrls[0] == "")
                                  ? null
                                  : imagesUrls,
                              'userId': authCubit.state.user!.id,
                              'datePosted': DateTime.now(),
                            }),
                          )
                          .then((_) {
                            if (context.mounted) {
                              context.read<RemoteServicesBloc>().add(
                                const FetchServices(),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Service created successfully'),
                                  duration: Duration(seconds: 1),
                                ),
                              );
                              Navigator.pushReplacementNamed(context, '/');
                            }
                          });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.secondary.withAlpha(200),
                    ),
                    child: const Text(
                      'Create Service',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      if (generationCubit.state is! GenerationIdle) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Please wait for the generation to finish.',
                            ),
                          ),
                        );
                        return;
                      }
                      Navigator.pushReplacementNamed(context, '/');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent.shade200,
                    ),
                    child: const Text('Cancel', style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
