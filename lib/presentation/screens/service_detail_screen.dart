import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/core/constants/strings.dart';
import 'package:miuni_entrance_project/data/models/service_model.dart';

class ServiceDetailScreen extends StatelessWidget {
  final ServiceModel service;
  const ServiceDetailScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 55),
        child: IconButton(
          icon: const Icon(Icons.bookmark_border),
          onPressed: () {}, // TODO: add functionality to add to a hive database
        ),
      ),
      appBar: AppBar(
        title: Text(appName, style: TextStyle(fontSize: 30)),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            children: [
              Row(
                children: [
                  (service.pictureUrl != null
                      ? Container(
                          width: 120,
                          height: 120,
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(shape: BoxShape.circle),
                          child: Image.network(
                            service.pictureUrl!,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Icon(
                          Icons.account_circle_outlined,
                          color: Theme.of(
                            context,
                          ).colorScheme.secondary.withAlpha(200),
                          size: 120,
                        )),
                  Padding(
                    padding: const EdgeInsets.only(left: 12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          service.name,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                        ),

                        Text(
                          service.location,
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
                          child: FloatingActionButton(
                            shape: StadiumBorder(),
                            elevation: 0,
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.secondary.withAlpha(200),
                            onPressed: () {},
                            child: const Text(
                              'Contact Worker',
                              style: TextStyle(color: Colors.white),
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
                "Rate Service:",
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
                      onPressed:
                          () {}, // TODO: add functionality to rate service with cubit functions
                      icon: Icon(
                        Icons.star_border,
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
                children: [
                  Text(
                    service.datePosted,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 70,
                child: SingleChildScrollView(
                  child: Text(
                    service.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                    ),
                  ),
                ),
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

              SizedBox(
                height: 242,
                child: GridView.count(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  shrinkWrap: true,
                  children: (service.imagesUrls != null)
                      ? List.generate(
                          service.imagesUrls!.length,
                          (index) => Container(
                            width: 80,
                            height: 80,
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Image.network(
                              service.imagesUrls![index],
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      : List.generate(
                          6,
                          (index) => Icon(Icons.image_outlined, size: 90),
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
