import 'package:flutter/material.dart';
import '../../data/food_service.dart';
import 'package:beamer/beamer.dart';

class FoodCard extends StatelessWidget {
  final FoodItem foodItem;

  const FoodCard({super.key, required this.foodItem});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            foodItem.imageUrl,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(foodItem.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("\$${foodItem.price.toStringAsFixed(2)} • ${foodItem.description}"),
        onTap: () {
          Beamer.of(context).beamToNamed('/food/${foodItem.id}');
        },
      ),
    );
  }
}
