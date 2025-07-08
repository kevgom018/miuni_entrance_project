import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/data/models/service_model.dart';
import 'package:miuni_entrance_project/presentation/screens/service_detail_screen.dart';

class ListingCard extends StatelessWidget {
  final ServiceModel service;
  const ListingCard({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ServiceDetailScreen(service: service),
          ),
        );
      },
      child: Container(
        height: 200,
        // width: 300,
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        height: 25,
                        width: service.stars * 120 / 5,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: service.stars,
                          itemBuilder: (context, index) {
                            return Icon(
                              Icons.star,
                              color: Theme.of(context).colorScheme.primary,
                            );
                          },
                        ),
                      ),
                      SizedBox(
                        height: 25,
                        width: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 5 - service.stars,
                          itemBuilder: (context, index) {
                            return Icon(
                              Icons.star_border,
                              color: Theme.of(context).colorScheme.primary,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {}, // TODO: implement adding to favorite
                    child: Icon(
                      Icons.bookmark_border,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Text(
                service.name,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                service.location,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  (service.pictureUrl != null
                      ? Container(
                          width: 35,
                          height: 35,
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(shape: BoxShape.circle),
                          child: Image.network(
                            service.pictureUrl!,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Icon(
                          Icons.account_circle_outlined,
                          color: Theme.of(context).colorScheme.primary,
                          size: 35,
                        )),

                  const SizedBox(width: 10),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service.workerName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withAlpha(150),
                        ),
                      ),
                      Text(
                        service.datePosted,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withAlpha(100),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
