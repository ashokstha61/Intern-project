import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_api_service.dart';

final apiDemoProvider = FutureProvider<List<Map<String, String>>>((ref) async {
  final service = ApiDemoService();
  return service.fetchItems();
});
