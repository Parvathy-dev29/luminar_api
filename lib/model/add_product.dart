// To parse this JSON data, do
//
//     final addproductResponsemodel = addproductResponsemodelFromJson(jsonString);

import 'dart:convert';

AddproductResponsemodel addproductResponsemodelFromJson(String str) => AddproductResponsemodel.fromJson(json.decode(str));

String addproductResponsemodelToJson(AddproductResponsemodel data) => json.encode(data.toJson());

class AddproductResponsemodel {
    String? name;
    String? description;
    int? price;
    int? stock;
    String? category;

    AddproductResponsemodel({
        this.name,
        this.description,
        this.price,
        this.stock,
        this.category,
    });

    factory AddproductResponsemodel.fromJson(Map<String, dynamic> json) => AddproductResponsemodel(
        name: json["name"],
        description: json["description"],
        price: json["price"],
        stock: json["stock"],
        category: json["category"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "description": description,
        "price": price,
        "stock": stock,
        "category": category,
    };
}
