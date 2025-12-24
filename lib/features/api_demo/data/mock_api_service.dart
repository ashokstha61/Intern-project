import 'package:faker/faker.dart';

class ApiDemoService {
  final _faker = Faker();

  Future<List<Map<String, String>>> fetchItems() async {
    await Future.delayed(const Duration(seconds: 2)); // simulate network delay
    return List.generate(10, (index) {
      return {
        'title': _faker.food.dish(),
        'description': _faker.lorem.sentence(),
        'image':
            'https://picsum.photos/200/200?random=${index + 1}', // random image
      };
    });
  }
}
