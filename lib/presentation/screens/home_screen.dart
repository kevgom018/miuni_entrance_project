import 'dart:math';

import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/core/constants/strings.dart';
import 'package:miuni_entrance_project/data/models/service_model.dart';
import 'package:miuni_entrance_project/presentation/widgets/listing_card.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<ServiceModel> services = [
    // TODO: extract this to a firebase service
    ServiceModel(
      name: "Software Engineer",
      location: "Guaynabo",
      workerName: "Kevin Gomez",
      stars: 5,
      datePosted: "July 7, 2025",
      pictureUrl:
          "https://snworksceo.imgix.net/cds/58b1e522-dc3c-45ca-874d-e127b6fa8470.sized-1000x1000.jpg?w=1000&dpr=2",
      description:
          "Expert in mobile and web app development using Flutter and Firebase.",
      imagesUrls: List.generate(
        Random.secure().nextInt(10) + 5,
        (index) => "https://picsum.photos/id/${index * 100}/80",
      ),
    ),
    ServiceModel(
      name: "Gardener",
      location: "San Juan",
      workerName: "Carlos Sanchez",
      stars: 4,
      datePosted: "July 7, 2025",
      description:
          "Professional gardening services including landscaping and plant care.",
      imagesUrls: List.generate(
        Random.secure().nextInt(10) + 5,
        (index) => "https://picsum.photos/id/${index * 100}/80",
      ),
    ),
    ServiceModel(
      name: "Cleaning Lady",
      location: "Bayamon",
      workerName: "Maria Lopez",
      stars: 1,
      datePosted: "July 6, 2025",
      description:
          "Residential and commercial cleaning with attention to detail.",
      imagesUrls: List.generate(
        Random.secure().nextInt(10) + 5,
        (index) => "https://picsum.photos/id/${index * 100}/80",
      ),
    ),
    ServiceModel(
      name: "Pool Maintenance",
      location: "Ponce",
      workerName: "Jose Martinez",
      stars: 2,
      datePosted: "July 5, 2025",
      description:
          "Regular pool cleaning, chemical balance, and equipment checks.",
      imagesUrls: List.generate(
        Random.secure().nextInt(10) + 5,
        (index) => "https://picsum.photos/id/${index * 100}/80",
      ),
    ),
    ServiceModel(
      name: "Electrician",
      location: "Mayaguez",
      workerName: "Luis Rodriguez",
      stars: 3,
      datePosted: "July 4, 2025",
      description:
          "Licensed electrician for residential and commercial wiring jobs.",
      imagesUrls: List.generate(
        Random.secure().nextInt(10) + 5,
        (index) => "https://picsum.photos/id/${index * 100}/80",
      ),
    ),
    ServiceModel(
      name: "Mechanic",
      location: "Caguas",
      workerName: "Ana Rivera",
      stars: 2,
      datePosted: "July 3, 2025",
      description:
          "Car diagnostics, repair, and maintenance by certified mechanic.",
      imagesUrls: List.generate(
        Random.secure().nextInt(10) + 5,
        (index) => "https://picsum.photos/id/${index * 100}/80",
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 55),
        child: IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () {
            Navigator.pushNamed(context, '/settings');
          },
        ),
      ),
      appBar: AppBar(
        title: Text(appName, style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(
          context,
        ).colorScheme.secondary, //.withAlpha(200),
      ),
      backgroundColor: Theme.of(context).primaryColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: Center(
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

              // const SizedBox(height: 12),
              SizedBox(
                width: 320,
                height: 650,
                child: ListView.builder(
                  itemCount: services.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: ListingCard(service: services[index]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
