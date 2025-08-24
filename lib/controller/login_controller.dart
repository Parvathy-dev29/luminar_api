import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:luminar_api/app-utils/app_utils.dart';
import 'package:luminar_api/model/login_model.dart';
import 'package:luminar_api/service_class/api_services/api_service.dart';
import 'package:luminar_api/view/homescreen.dart';

class LoginController with ChangeNotifier {
  bool isloding = false;

  Future<void> login({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    isloding = true;
    notifyListeners();
    final response = await ApiService.post(
      endpointUrl: "/login",
      headers: {"Content-Type": "application/json"},
      postbody: {"email": email, "password": password},
    );
    if (response != null) {
      LoginResponsemodel logindata = loginResponsemodelFromJson(response);
      log(logindata.access.toString());
      await AppUtils.storetoken(logindata.access.toString());
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
        (route) => false,
      );
    }
    isloding = false;
    notifyListeners();
  }
}
