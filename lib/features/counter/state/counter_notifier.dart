import 'package:flutter_riverpod/flutter_riverpod.dart';

class CounterNotifier extends Notifier<int> {
  @override
  int build() {
    return 0; // initial counter value
  }

  void increment() => state++;
   void decrement() {
    if (state > 0) {
      state--;
    }
  }
  void reset() => state = 0;
}
