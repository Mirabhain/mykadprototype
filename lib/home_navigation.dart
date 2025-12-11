import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view/home_screen.dart';
import '../view/education_access_screen.dart';
import '../view/health_access_screen.dart';
import '../view/business_access_screen.dart';
import '../viewmodels/user_profile_view_model.dart';

class HomeNavigation extends StatefulWidget {
  const HomeNavigation({super.key});

  @override
  State<HomeNavigation> createState() => _HomeNavigationState();
}

class _HomeNavigationState extends State<HomeNavigation> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final userProfile = Provider.of<UserProfileViewModel>(context).user;

    final screens = [
      const HomeScreen(),
      EducationAccessScreen(userProfile: userProfile),
      HealthAccessScreen(userProfile: userProfile),
      BusinessAccessScreen(userProfile: userProfile),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Education'),
          BottomNavigationBarItem(icon: Icon(Icons.health_and_safety), label: 'Health'),
          BottomNavigationBarItem(icon: Icon(Icons.business_center), label: 'Business'),
        ],
      ),
    );
  }
}
