import 'package:flutter/material.dart';
import '../../models/user_profile.dart';

class DashboardScreen extends StatelessWidget {
  final UserProfile userProfile;

  const DashboardScreen({super.key, required this.userProfile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Welcome, ${userProfile.name}"),
      ),
    );
  }
}
