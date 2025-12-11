import 'package:flutter/material.dart';
import '../../viewmodels/tap_card_viewmodel.dart';
import '../../models/user_profile.dart';
import 'dashboard_screen.dart';

class TapCardScreen extends StatefulWidget {
  const TapCardScreen({super.key});

  @override
  State<TapCardScreen> createState() => _TapCardScreenState();
}

class _TapCardScreenState extends State<TapCardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final TapCardViewModel viewModel = TapCardViewModel();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _authenticate() async {
    UserProfile user = await viewModel.authenticate();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardScreen(userProfile: user),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // your UI remains same
      ),
    );
  }
}
