import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/core/helper/database_helper.dart';
import 'package:hijact_basecamp/core/routes/routes.dart';
import 'package:hijact_basecamp/core/theme/theme.dart';
import 'package:hijact_basecamp/firebase_options.dart';
import 'package:hijact_basecamp/presentation/pages/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.instance.database;
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: theme,
      initialRoute: SplashScreen.routeName,
      onGenerateRoute: generateRoutes,
    );
  }
}
