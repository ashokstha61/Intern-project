import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internshipproject/features/counter/state/counter_provider.dart';

class CounterButtons extends ConsumerWidget {
  const CounterButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(counterProvider);
    final notifier = ref.read(counterProvider.notifier);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Counter: $counter',
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: notifier.increment,
              child: const Text('+'),
            ),
            const SizedBox(width: 20),
            ElevatedButton(
              onPressed: () {
                if (counter > 0) {
                  notifier.decrement();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Counter can't go below 0")),
                  );
                }
              },
              child: const Text('-'),
            ),
            const SizedBox(width: 20),
            ElevatedButton(
              onPressed: () {
                notifier.reset();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Counter reset to 0")),
                );
              },
              child: const Text('Reset'),
            ),
          ],
        ),
      ],
    );
  }
}
