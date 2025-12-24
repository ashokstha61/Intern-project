import 'package:flutter_riverpod/flutter_riverpod.dart';

final homeTextProvider = Provider<String>((ref) {
  return 'Welcome to your first Riverpod app!';
});
