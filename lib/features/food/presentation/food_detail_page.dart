import 'package:flutter/material.dart';
import 'package:internshipproject/features/food/data/food_service.dart';

class FoodDetailPage extends StatelessWidget {
  final FoodItem foodItem;

  const FoodDetailPage({super.key, required this.foodItem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(foodItem.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                foodItem.imageUrl,
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(foodItem.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("\$${foodItem.price.toStringAsFixed(2)}", style: const TextStyle(fontSize: 20, color: Colors.green)),
            const SizedBox(height: 10),
            Text(foodItem.description, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
