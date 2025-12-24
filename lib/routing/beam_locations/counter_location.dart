import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import '../../features/counter/presentation/counter_page.dart';

class CounterLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => ['/counter'];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    return [
      BeamPage(
        key: const ValueKey('counter'),
        title: 'Counter',
        child: const CounterPage(),
      ),
    ];
  }
}
