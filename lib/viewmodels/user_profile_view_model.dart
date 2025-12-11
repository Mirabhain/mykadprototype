import 'package:flutter/material.dart';
import '../models/user_profile.dart';

class UserProfileViewModel extends ChangeNotifier {
  // Initial user data
  UserProfile _user = UserProfile(
    name: 'Amira',
    icNumber: '04030708****',
    fullIC : '040307080124',
    age: 22,
    isStudent: true,
    isEmployee: false,
    isSeniorCitizen: false,
    hasHealthRecord: true,
    loyaltyPoints: 120,
  );

  // Getter to access the user profile
  UserProfile get user => _user;

  // Update the entire user profile
  void updateUser(UserProfile newUser) {
    _user = newUser;
    notifyListeners();
  }

  // Add loyalty points
  void addLoyaltyPoints(int points) {
    _user = UserProfile(
      name: _user.name,
      icNumber: user.icNumber,
      fullIC : user.fullIC,
      age: _user.age,
      isStudent: _user.isStudent,
      isEmployee: _user.isEmployee,
      isSeniorCitizen: _user.isSeniorCitizen,
      hasHealthRecord: _user.hasHealthRecord,
      loyaltyPoints: _user.loyaltyPoints + points,
    );
    notifyListeners();
  }
}
