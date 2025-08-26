import 'package:flutter/foundation.dart';
import 'package:luminar_api/app-utils/app_utils.dart';
import 'package:luminar_api/model/product_models.dart';
import 'package:luminar_api/service_class/api_services/api_service.dart';

class HomeController with ChangeNotifier {
  bool isloding = false;
  List product = [];

  get products => null;
  Future<void> fetchmyproduct() async {
    isloding = true;
    notifyListeners();
    String token = await AppUtils.gettoken();
    final response = await ApiService.getData(
      endpointUrl: "/my-products/",
      headers: ApiService.getheder(token: token),
    );
    if (response != null) {
      ProductsRespModel data = productsResModelFromJson(response);
      product = data.products ?? [];
    }
    isloding = false;
    notifyListeners();
  }

  Future<void> deletepd(String productid) async {
    String token = await AppUtils.gettoken();
    final response = ApiService.deleteData(
      endpointUrl: "/product-delete/$productid/",
      headers: ApiService.getheder(token: token),
    );
    if (response != null) {
      fetchmyproduct();
    }
  }
}
