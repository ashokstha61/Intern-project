import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'counter_notifier.dart';

final counterProvider = NotifierProvider<CounterNotifier, int>(() => CounterNotifier());
