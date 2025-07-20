import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_bloc.dart';
import 'package:miuni_entrance_project/presentation/blocs/services/remote/remote_service_event.dart';
import 'package:miuni_entrance_project/presentation/cubits/generation/generation_cubit.dart';
import 'package:miuni_entrance_project/presentation/cubits/generation/generation_state.dart';
import 'package:miuni_entrance_project/presentation/cubits/service/service_cubit.dart';
import 'package:miuni_entrance_project/presentation/widgets/description_generator_button.dart';
import 'package:miuni_entrance_project/presentation/widgets/drop_down_entry.dart';
import 'package:miuni_entrance_project/presentation/widgets/form_input_decoration.dart';
import 'package:url_launcher/url_launcher.dart';

class EditServiceScreen extends StatelessWidget {
  late final TextEditingController _nameController;
  late final TextEditingController _locationController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _imagesUrlsController;
  late final TextEditingController _priceUnitController;
  late final TextEditingController _paymentRateController;
  late final TextEditingController _paymentRateTypeController;

  EditServiceScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final ServiceCubit serviceCubit = context.read<ServiceCubit>();
    final ServiceModel service = serviceCubit.state.service!;

    _nameController = TextEditingController(text: service.name);
    _locationController = TextEditingController(text: service.location);
    _descriptionController = TextEditingController(text: service.description);
    _imagesUrlsController = TextEditingController(
      text: service.imagesUrls?.join(", "),
    );
    if (service.price != "Custom Prices") {
      _priceUnitController = TextEditingController(text: service.price[0]);
      _paymentRateController = TextEditingController(
        text: service.price.substring(1).split(" ")[0],
      );
      _paymentRateTypeController = TextEditingController(
        text: service.price.substring(service.price.indexOf(' ') + 1),
      );
    } else {
      _priceUnitController = TextEditingController(text: "\$");
      _paymentRateController = TextEditingController(text: "0");
      _paymentRateTypeController = TextEditingController(text: "Custom Prices");
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Service", style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        actions: [
          IconButton(
            padding: EdgeInsets.only(right: 28),
            icon: const Icon(Icons.check_circle),
            onPressed: () async {
              if (context.read<GenerationCubit>().state is! GenerationIdle){
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please wait for the generation to finish.'),
                  ),
                );
                return;
              }
              if (_formKey.currentState!.validate() && context.mounted) {
              final name = _nameController.text;
              final location = _locationController.text;
              final date = DateTime.now();
              final description = _descriptionController.text;
              final priceUnit = _priceUnitController.text;
              final paymentRate = _paymentRateController.text;
              final paymentRateType = _paymentRateTypeController.text;
              final price = (paymentRateType == "Custom Prices")
                  ? "Custom Prices"
                  : "$priceUnit$paymentRate $paymentRateType";
              final imagesUrls = _imagesUrlsController.text
                  .replaceAll(RegExp(r'[\s"]'), "")
                  .split(",");
              final updatedData = {
                'name': name,
                'location': location,
                'datePosted': date,
                'price': price,
                'description': description,
                'imagesUrls': (imagesUrls[0] == "") ? null : imagesUrls,
              };
                final newService = ServiceModel.fromJson(
                  service.toJson()..addAll(
                    updatedData..addAll({
                      'workerName': service.workerName,
                      'photoUrl': service.photoUrl,
                    }),
                  ),
                );
                serviceCubit.updateService(newService).then((
                  _,
                ) {
                  if (context.mounted) {
                    context.read<RemoteServicesBloc>().add(
                      const FetchServices(),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Service updated successfully')),
                    );
                    Navigator.pop(context);
                  }
                });
              }
            },
          ),
        ],
      ),
      backgroundColor: Theme.of(context).primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Row(
                  children: [
                    Visibility(
                      visible: service.photoUrl != null,
                      replacement: Icon(
                        Icons.account_circle_outlined,
                        color: Theme.of(context).colorScheme.secondary,
                        size: 120,
                      ),
                      child: Container(
                        width: 120,
                        height: 120,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Image.network(
                          service.photoUrl.toString(),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormField(
                            controller: _nameController,
                            decoration: FormInputDecoration(
                              constraints: BoxConstraints(
                                maxWidth: 220,
                                maxHeight: 55,
                              ),
                              isCollapsed: true,
                              context: context,
                            ),
                            cursorColor: Theme.of(context).dividerColor,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyLarge?.color,
                            ),
                          ),

                          TextFormField(
                            controller: _locationController,
                            decoration: FormInputDecoration(
                              constraints: BoxConstraints(
                                maxWidth: 220,
                                maxHeight: 55,
                              ),
                              isCollapsed: true,
                              context: context,
                            ),
                            cursorColor: Theme.of(context).dividerColor,
                            style: TextStyle(
                              fontSize: 16,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.color,
                            ),
                          ),

                          Text(
                            service.workerName,
                            style: TextStyle(
                              fontSize: 16,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.color,
                            ),
                          ),

                          const SizedBox(height: 10),

                          SizedBox(
                            width: 150,
                            height: 50,
                            child: TextButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(
                                  Theme.of(
                                    context,
                                  ).colorScheme.secondary.withAlpha(200),
                                ),
                              ),
                              onPressed: () async {
                                final Uri launchUri = Uri(
                                  scheme: 'tel',
                                  path: service.contactNumber.replaceAll(
                                    RegExp(r'[\s()-]'),
                                    '',
                                  ),
                                );
                                await launchUrl(
                                  launchUri,
                                  mode: LaunchMode.externalApplication,
                                );
                              },
                              child: Text(
                                " Contact Worker ",
                                style: TextStyle(
                                  color: Colors
                                      .white, // TODO: replace with corresponding text color
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Divider(),

                const SizedBox(height: 10),

                Text(
                  "Rate Service: (${service.numVotes})",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                ),

                SizedBox(
                  height: 50,
                  width: 250,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return IconButton(
                        iconSize: 50,
                        padding: EdgeInsets.all(0),
                        onPressed: () {},
                        icon: Icon(
                          (index < service.stars.truncate())
                              ? Icons.star
                              : (index < service.stars)
                              ? Icons.star_half
                              : Icons.star_border,
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Text(
                      "Description:",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Posted: ${service.formatedDate()}"),
                    PriceEditor(
                      priceUnitController: _priceUnitController,
                      paymentRateController: _paymentRateController,
                      paymentRateTypeController: _paymentRateTypeController,
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                DescriptionEditor(
                  descriptionController: _descriptionController,
                  nameController: _nameController,
                  context: context,
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Text(
                      "Images:",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: _imagesUrlsController,
                  maxLines: 7,
                  decoration: FormInputDecoration(
                    isCollapsed: true,
                    context: context,
                  ),
                  cursorColor: Theme.of(context).dividerColor,
                ),
                const SizedBox(height: 20),

                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("Confirm Deletion"),
                          content: Text(
                            "Are you sure you want to delete this service? This action cannot be undone.",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                "Cancel",
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).textTheme.bodyMedium?.color,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                if (context.read<GenerationCubit>().state is! GenerationIdle){
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Please wait for the generation to finish.'),
                                    ),
                                  );
                                  return;
                                }
                                serviceCubit
                                    .deleteService(service)
                                    .then((_) {
                                      if (context.mounted) {
                                        context.read<RemoteServicesBloc>().add(
                                          const FetchServices(),
                                        );
                                        // Pop the dialog
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Service deleted successfully',
                                            ),
                                          ),
                                        );
                                        // Pop the edit screen and the detail screen
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                      }
                                    });
                              },
                              child: Text(
                                "Delete",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: SizedBox(
                    width: 100,
                    height: 20,
                    child: Center(
                      child: Text(
                        "Delete",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PriceEditor extends StatefulWidget {
  final TextEditingController priceUnitController;
  final TextEditingController paymentRateController;
  final TextEditingController paymentRateTypeController;

  const PriceEditor({
    super.key,
    required this.priceUnitController,
    required this.paymentRateController,
    required this.paymentRateTypeController,
  });

  @override
  State<PriceEditor> createState() => _PriceEditorState();
}

class _PriceEditorState extends State<PriceEditor> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Visibility(
          visible: widget.paymentRateTypeController.text != 'Custom Prices',
          replacement: const SizedBox(height: 0, width: 0),
          child: Row(
            children: [
              SizedBox(
                width: 20,
                height: 25,
                child: DropdownMenu(
                  menuStyle: MenuStyle(
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    alignment: Alignment.bottomLeft,
                  ),
                  textStyle: TextStyle(color: Colors.transparent),
                  trailingIcon: Text(
                    widget.priceUnitController.text,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  controller: widget.priceUnitController,
                  onSelected: (value) {
                    setState(() {
                      widget.priceUnitController.text = value!;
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
                  inputDecorationTheme: InputDecorationTheme(
                    isCollapsed: true,
                    constraints: BoxConstraints(maxHeight: 25),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              TextFormField(
                onChanged: (value) => setState(() {}),
                textAlign: TextAlign.center,
                controller: widget.paymentRateController,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
                keyboardType: TextInputType.number,
                decoration: FormInputDecoration(
                  isCollapsed: true,
                  isDense: true,
                  constraints: BoxConstraints(
                    minWidth: 12,
                    maxWidth: min(
                      72,
                      max(12, widget.paymentRateController.text.length * 12),
                    ),
                    maxHeight: 30,
                  ),
                  context: context,
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      double.tryParse(value) == null) {
                    return 'Please enter a valid payment rate';
                  }
                  return null;
                },
                cursorColor: Theme.of(context).dividerColor,
              ),
            ],
          ),
        ),
        const SizedBox(width: 5),
        SizedBox(
          width: (widget.paymentRateTypeController.text.length * 10),
          height: 25,
          child: DropdownMenu(
            textStyle: TextStyle(color: Colors.transparent),
            trailingIcon: Text(
              widget.paymentRateTypeController.text,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            inputDecorationTheme: InputDecorationTheme(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              isCollapsed: true,
              constraints: BoxConstraints(maxHeight: 25),
            ),
            menuStyle: MenuStyle(
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              alignment: Alignment.bottomLeft,
            ),
            onSelected: (value) {
              setState(() {
                widget.paymentRateTypeController.text = value.toString();
              });
            },
            controller: widget.paymentRateTypeController,
            dropdownMenuEntries: [
              DropdownEntry(value: '/ hr', label: 'hr'),
              DropdownEntry(value: '/ day', label: 'day'),
              DropdownEntry(value: '/ week', label: 'week'),
              DropdownEntry(value: '/ month', label: 'month'),
              DropdownEntry(value: 'Per Service', label: 'Per Service'),
              DropdownEntry(value: 'Custom Prices', label: 'Custom'),
            ],
          ),
        ),
      ],
    );
  }
}


class DescriptionEditor extends StatefulWidget {
  const DescriptionEditor({
    super.key,
    required this.descriptionController,
    required this.nameController,
    required this.context,
  });

  final TextEditingController descriptionController;
  final TextEditingController nameController;
  final BuildContext context;

  @override
  State<DescriptionEditor> createState() => _DescriptionEditorState();
}

class _DescriptionEditorState extends State<DescriptionEditor> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<GenerationCubit, GenerationState>(
      listener: (context, state) {
        if (state is GenerationActive) {
          widget.descriptionController.text = state.text;
        }
      },
      child: SizedBox(
        height: 72,
        child: SingleChildScrollView(
          child: TextFormField(
            onChanged: (value) {
              setState(() {});
            },
            controller: widget.descriptionController,
            maxLines: 3,
            decoration: FormInputDecoration(
              isCollapsed: true,
              context: context,
              suffixIcon: DescriptionGeneratorButton(
                generationCubit: context.watch<GenerationCubit>(),
                context: context,
                descriptionController: widget.descriptionController,
              ),
            ),
            cursorColor: Theme.of(context).dividerColor,
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
          ),
        ),
      ),
    );
  }
}
