import 'package:circle_tech/features/scanner_dashboard/presentation/screens/main_dashboard_screen.dart';
import 'package:circle_tech/features/welcome/presentation/screens/welcome_screen.dart';
import 'package:circle_tech/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/datasources/scanner_local_data_source.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/presentation/cubit/public_scanner_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await GoogleSignIn.instance.initialize(
    serverClientId:
    '605711365848-latuv4gdf3hn738remouljdukbjn7upi.apps.googleusercontent.com',
  );
  runApp(const CircleTechApp());
}

class CircleTechApp extends StatelessWidget {
  const CircleTechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => PublicScannerCubit(ScannerLocalDataSource()),
        ),
        BlocProvider(
          create: (_) => AuthCubit(AuthRemoteDataSource()),
        ),
      ],
      child: MaterialApp(
        title: 'CircleTech',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.white,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF388BF2),
            primary: const Color(0xFF388BF2),
          ),
        ),
        builder: (context, child) {
          final mediaQuery = MediaQuery.of(context);
          final clampedScaler = mediaQuery.textScaler.clamp(
            minScaleFactor: 0.85,
            maxScaleFactor: 1.15,
          );
          return MediaQuery(
            data: mediaQuery.copyWith(textScaler: clampedScaler),
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: const WelcomeScreen(),
      ),
    );
  }
}