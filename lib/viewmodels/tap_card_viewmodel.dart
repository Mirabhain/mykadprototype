import 'dart:async';
import '../models/user_profile.dart';

class TapCardViewModel {
  Future<UserProfile> authenticate() async {
    await Future.delayed(const Duration(milliseconds: 1500));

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
