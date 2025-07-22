import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/data/models/service.dart';

class RatingDisplay extends StatelessWidget {
  const RatingDisplay({
    super.key,
    required this.service,
    required this.iconSize,
  });

  final ServiceModel service;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: iconSize,
      width: iconSize * 5,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Icon(
            (index < service.stars.truncate())
                ? Icons.star
                : (index < service.stars)
                ? Icons.star_half
                : Icons.star_border,
            color: Theme.of(context)
                .colorScheme
                .primary, // TODO: replace with corresponding color from theme
            size: iconSize,
          );
        },
      ),
    );
  }
}
