// To parse this JSON data, do
//
//     final productsResModel = productsResModelFromJson(jsonString);

import 'dart:convert';

ProductsRespModel productsResModelFromJson(String str) =>
    ProductsRespModel.fromJson(json.decode(str));

String productsResModelToJson(ProductsRespModel data) =>
    json.encode(data.toJson());

class ProductsRespModel {
  String? msg;
  List<ProductModel>? products;

  ProductsRespModel({this.msg, this.products});

  factory ProductsRespModel.fromJson(Map<String, dynamic> json) =>
      ProductsRespModel(
        msg: json["Msg"],
        products: json["data"] == null
            ? []
            : List<ProductModel>.from(
                json["data"]!.map((x) => ProductModel.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
    "Msg": msg,
    "data": products == null
        ? []
        : List<dynamic>.from(products!.map((x) => x.toJson())),
  };
}

class ProductModel {
  num? id;
  String? name;
  String? description;
  num? price;
  num? stock;
  String? category;
  dynamic imageUrl;
  num? user;

  ProductModel({
    this.id,
    this.name,
    this.description,
    this.price,
    this.stock,
    this.category,
    this.imageUrl,
    this.user,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    price: json["price"],
    stock: json["stock"],
    category: json["category"],
    imageUrl: json["image_url"],
    user: json["user"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "price": price,
    "stock": stock,
    "category": category,
    "image_url": imageUrl,
    "user": user,
  };
}