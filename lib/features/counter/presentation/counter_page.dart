import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'widgets/counter_buttons.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Feature'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Beamer.of(context).beamToNamed('/home'); 
          
          },
        ),
      ),
      body: const Center(child: CounterButtons()),
    );
  }
}
