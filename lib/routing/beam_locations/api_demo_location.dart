import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import '../../features/api_demo/presentation/api_demo_page.dart';

class ApiDemoLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => ['/api-demo'];
  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    return [
      BeamPage(
        key: const ValueKey('api-demo'),
        title: 'API Demo',
        child: const ApiDemoPage(),
      ),
    ];
  }
}
