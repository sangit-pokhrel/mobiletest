// // import 'package:flutter/material.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:hive_flutter/hive_flutter.dart';
// // import 'package:kalamkart_mobileapp/app/service_locator/service_locator.dart' as di;

// // // Hive Model
// // // import 'package:kalamkart_mobileapp/features/auth/data/model/user_hive_model.dart';

// // // Bloc ViewModels
// // import 'package:kalamkart_mobileapp/features/auth/presentation/view_model/login_viewmodel/login_viewmodel.dart';
// // import 'package:kalamkart_mobileapp/features/auth/presentation/view_model/signup_viewmodel/signup_viewmodel.dart';

// // // Screens
// // import 'package:kalamkart_mobileapp/features/auth/presentation/view/login_screen.dart';
// // import 'package:kalamkart_mobileapp/features/auth/presentation/view/signup_screen.dart';
// // import 'package:kalamkart_mobileapp/features/home/presentation/view/dashboard_screen.dart' as home;
// // import 'package:kalamkart_mobileapp/features/splash/presentation/view/splash_screen_View.dart'; // ✅ SplashScreen

// // void main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   await Hive.initFlutter();

// //   // Hive.registerAdapter(UserHiveModelAdapter());

// //   await di.init(); // service locator init

// //   runApp(const KalamKartApp());
// // }

// // class KalamKartApp extends StatelessWidget {
// //   const KalamKartApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MultiBlocProvider(
// //       providers: [
// //         BlocProvider(create: (_) => di.sl<LoginViewModel>()),
// //         BlocProvider(create: (_) => di.sl<SignupViewModel>()),
// //       ],
// //       child: MaterialApp(
// //         debugShowCheckedModeBanner: false,
// //         title: 'KalamKart',
// //         theme: ThemeData(fontFamily: 'Roboto'),
// //         initialRoute: '/', 
// //         routes: {
// //           '/': (_) => const SplashScreen(),     
// //           '/login': (_) => const LoginScreen(), 
// //           '/signup': (_) => const SignupScreen(),
// //           '/dashboard': (_) => const home.DashboardScreen(), 
// //         },
// //       ),
// //     );
// //   }
// // }
// // ✅ Import the route observer and favorites screen
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:kalamkart_mobileapp/app/service_locator/service_locator.dart' as di;

// // ViewModels
// import 'package:kalamkart_mobileapp/features/auth/presentation/view_model/login_viewmodel/login_viewmodel.dart';
// import 'package:kalamkart_mobileapp/features/auth/presentation/view_model/signup_viewmodel/signup_viewmodel.dart';

// // Screens
// import 'package:kalamkart_mobileapp/features/auth/presentation/view/login_screen.dart';
// import 'package:kalamkart_mobileapp/features/auth/presentation/view/signup_screen.dart';
// import 'package:kalamkart_mobileapp/features/home/presentation/view/dashboard_screen.dart' as home;
// import 'package:kalamkart_mobileapp/features/splash/presentation/view/splash_screen_View.dart';

// // Add route observer globally
// final RouteObserver<ModalRoute<void>> routeObserver = RouteObserver<ModalRoute<void>>();

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Hive.initFlutter();

//   await di.init(); // service locator init

//   runApp(const KalamKartApp());
// }

// class KalamKartApp extends StatelessWidget {
//   const KalamKartApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(create: (_) => di.sl<LoginViewModel>()),
//         BlocProvider(create: (_) => di.sl<SignupViewModel>()),
//       ],
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: 'KalamKart',
//         theme: ThemeData(fontFamily: 'Roboto'),
//         initialRoute: '/',
//         routes: {
//           '/': (_) => const SplashScreen(),
//           '/login': (_) => const LoginScreen(),
//           '/signup': (_) => const SignupScreen(),
//           '/dashboard': (_) => const home.DashboardScreen(),
//         },
//         navigatorObservers: [routeObserver], // ✅ Attach the route observer
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kalamkart_mobileapp/app/service_locator/service_locator.dart' as di;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shake/shake.dart';

// ViewModels
import 'package:kalamkart_mobileapp/features/auth/presentation/view_model/login_viewmodel/login_viewmodel.dart';
import 'package:kalamkart_mobileapp/features/auth/presentation/view_model/signup_viewmodel/signup_viewmodel.dart';

// Screens
import 'package:kalamkart_mobileapp/features/auth/presentation/view/login_screen.dart';
import 'package:kalamkart_mobileapp/features/auth/presentation/view/signup_screen.dart';
import 'package:kalamkart_mobileapp/features/home/presentation/view/dashboard_screen.dart' as home;
import 'package:kalamkart_mobileapp/features/splash/presentation/view/splash_screen_View.dart';

final RouteObserver<ModalRoute<void>> routeObserver = RouteObserver<ModalRoute<void>>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await di.init();

  runApp(const KalamKartApp());
}

class KalamKartApp extends StatefulWidget {
  const KalamKartApp({super.key});

  @override
  State<KalamKartApp> createState() => _KalamKartAppState();
}

class _KalamKartAppState extends State<KalamKartApp> {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  ShakeDetector? shakeDetector;

  @override
  void initState() {
    super.initState();

    shakeDetector = ShakeDetector.autoStart(onPhoneShake: () async {
      // Logout on shake
      await secureStorage.deleteAll();
      if (navigatorKey.currentContext != null) {
        Navigator.of(navigatorKey.currentContext!).pushNamedAndRemoveUntil('/login', (route) => false);
      }
    });
  }

  @override
  void dispose() {
    shakeDetector?.stopListening();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<LoginViewModel>()),
        BlocProvider(create: (_) => di.sl<SignupViewModel>()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'KalamKart',
        theme: ThemeData(fontFamily: 'Roboto'),
        navigatorKey: navigatorKey, // Use global navigator key
        navigatorObservers: [routeObserver],
        initialRoute: '/',
        routes: {
          '/': (_) => const SplashScreen(),
          '/login': (_) => const LoginScreen(),
          '/signup': (_) => const SignupScreen(),
          '/dashboard': (_) => const home.DashboardScreen(),
        },
      ),
    );
  }
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
