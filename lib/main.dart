import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// ViewModels
import 'viewmodels/loyalty_viewmodel.dart';
import 'viewmodels/audit_log_viewmodel.dart';
import 'viewmodels/signature_viewmodel.dart';
// Models
import 'models/loyalty_model.dart';
// Views
import 'view/loyalty_rewards_screen.dart';
import 'view/audit_log_screen.dart';
import 'view/digital_signature_screen.dart';
//home
import 'home_navigation.dart';
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeNavigationViewModel()),
        // Add other ViewModels here
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeNavigation(),
    );
  }
}
