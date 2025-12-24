import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/food_service.dart';

final foodListProvider = Provider<List<FoodItem>>((ref) {
  final service = FoodService();
  return service.fetchFoodItems();
});
