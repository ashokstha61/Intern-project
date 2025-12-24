// import 'package:beamer/beamer.dart';
// import 'beam_locations/home_location.dart';
// import 'beam_locations/counter_location.dart';
// import 'beam_locations/api_demo_location.dart';
// import 'beam_locations/food_location.dart'; // <- must import

// final routerDelegate = BeamerDelegate(
//   guards: [],
//   locationBuilder: BeamerLocationBuilder(
//     beamLocations: [
//       HomeLocation(),
//       CounterLocation(),
//       ApiDemoLocation(),
//       FoodLocation(), // <- must be added here
//     ],
//   ),
// );

import 'package:beamer/beamer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internshipproject/core/utils/auth_notifiers.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/auth/presentation/registration_page.dart';
import '../../features/home/presentation/home_page.dart';

final routerProvider = Provider<BeamerDelegate>((ref) {
  final isLoggedIn = ref.watch(authNotifierProvider);
  return BeamerDelegate(
    guards: [
      BeamGuard(
        pathPatterns: ['/home'],
        check: (context, state) => isLoggedIn,
        beamToNamed: (origin, target) => '/login',
      ),
    ],
    locationBuilder: RoutesLocationBuilder(
      routes: {
        '/login': (context, state, _) => const LoginPage(),
        '/register': (context, state, _) => const RegistrationPage(),
        '/home': (context, state, _) => const HomePage(),
      },
    ).call,
    initialPath: isLoggedIn ? '/home' : '/login',
  );
});
