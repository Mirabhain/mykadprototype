import 'dart:async';
import '../models/user_profile.dart';
import 'package:flutter/material.dart';

class QRScanViewModel extends ChangeNotifier {
  bool isLoading = false;

  Future<UserProfile> simulateScan() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    isLoading = false;
    notifyListeners();

    return UserProfile(
      name: "Ahmad bin Abdullah",
      icNumber: "920315-08-****",
      fullIC: "920315-08-5432",
      age: 32,
      isStudent: false,
      isSeniorCitizen: false,
      hasHealthRecord: true,
      isEmployee: true,
      loyaltyPoints: 1250,
    );
  }
}
