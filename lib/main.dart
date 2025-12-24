import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'routing/app_router.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Riverpod & Beamer App',
      debugShowCheckedModeBanner: false,
      routerDelegate: ref.watch(routerProvider), // <- BeamerDelegate
      routeInformationParser: BeamerParser(), // <- parser
    );
  }
}
