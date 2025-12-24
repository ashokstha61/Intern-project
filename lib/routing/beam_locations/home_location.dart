import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import '../../features/home/presentation/home_page.dart';

class HomeLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathPatterns => ['/home'];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    return [
      BeamPage(
        key: const ValueKey('home'),
        title: 'Home',
        child: const HomePage(),
      ),
    ];
  }
}
