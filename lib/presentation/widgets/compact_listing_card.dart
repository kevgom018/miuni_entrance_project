import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miuni_entrance_project/data/models/service.dart';
import 'package:miuni_entrance_project/presentation/cubits/service/service_cubit.dart';
import 'package:miuni_entrance_project/presentation/widgets/rating_display.dart';

// TODO: polish this UI element
class CompactListingCard extends StatelessWidget {
  const CompactListingCard({
    super.key,
    required this.service,
  });
  final ServiceModel service;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<ServiceCubit>().viewService(service);
        Navigator.pushNamed(context, '/serviceDetails');
      },
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                service.name,
                style: TextStyle(
                  color: Theme.of(context)
                      .colorScheme
                      .primary,
                  fontSize: 10 * 17 / service.name.length,
                  // fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                service.location,
                style: TextStyle(
                  color: Theme.of(context)
                      .colorScheme
                      .primary,
                  fontSize: 10 * 14 / service.location.length,
                  // fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                service.price,
                style: TextStyle(
                  color: Theme.of(context).primaryColor.withAlpha(200),
                  fontSize: 13 * 13 / service.price.length,
                  // fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
              RatingDisplay(service: service, iconSize: 20),
            ],
          ),
        ),
      ),
    );
  }
}