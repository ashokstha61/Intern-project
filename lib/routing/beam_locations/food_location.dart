import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import '../../features/food/presentation/food_list_page.dart';
import '../../features/food/presentation/food_detail_page.dart';
import '../../features/food/data/food_service.dart';

class FoodLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => [
        '/food',       // List page
        '/food/:id',   // Detail page
      ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final id = state.pathParameters['id'];
    final service = FoodService();
    FoodItem? food;

    if (id != null) {
      food = service.getFoodById(id);
    }

    return [
      const BeamPage(
        key: ValueKey('food-list'),
        title: 'Food List',
        child: FoodListPage(),
      ),
      if (food != null)
        BeamPage(
          key: ValueKey('food-detail-$id'),
          title: food.name,
          child: FoodDetailPage(foodItem: food),
        ),
    ];
  }
}
