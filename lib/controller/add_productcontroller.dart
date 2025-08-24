import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:luminar_api/app-utils/app_utils.dart';
import 'package:luminar_api/model/add_product.dart';
import 'package:luminar_api/service_class/api_services/api_service.dart';

class AddProductController with ChangeNotifier {
  bool isLoading = false;

  Future<void> addProduct({
    String? name,
    String? description,
    int? price,
    int? stock,
    String? category,
  }) async {
    isLoading = true;
    notifyListeners();

    String token = await AppUtils.gettoken();

    final response = await ApiService.post(
      endpointUrl: "/product-create/",
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      postbody: {
        "name": name,
        "description": description,
        "price": price,
        "stock": stock,
        "category": category,
      },
    );

    if (response != null) {
    ;
    }

    isLoading = false;
    notifyListeners();
  }
}
