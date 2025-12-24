import 'package:faker/faker.dart';

class FoodItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}

class FoodService {
  final _faker = Faker();

  List<FoodItem> fetchFoodItems() {
    return List.generate(10, (index) {
      return FoodItem(
        id: index.toString(),
        name: _faker.food.dish(),
        description: _faker.lorem.sentence(),
        price: double.parse(
          (_faker.randomGenerator.decimal() * 20 + 5).toStringAsFixed(2),
        ),
        imageUrl: 'https://picsum.photos/200/200?random=${index + 10}',
      );
    });
  }

  FoodItem? getFoodById(String id) {
    // ignore: cast_from_null_always_fails
    return fetchFoodItems().firstWhere(
      (food) => food.id == id,
      // ignore: cast_from_null_always_fails
      orElse: () => null as FoodItem,
    );
  }
}
