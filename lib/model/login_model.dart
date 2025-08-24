// To parse this JSON data, do
//
//     final loginResponsemodel = loginResponsemodelFromJson(jsonString);

import 'dart:convert';

LoginResponsemodel loginResponsemodelFromJson(String str) => LoginResponsemodel.fromJson(json.decode(str));

String loginResponsemodelToJson(LoginResponsemodel data) => json.encode(data.toJson());

class LoginResponsemodel {
    String? refresh;
    String? access;
    int? id;
    String? name;
    String? place;
    String? email;

    LoginResponsemodel({
        this.refresh,
        this.access,
        this.id,
        this.name,
        this.place,
        this.email,
    });

    factory LoginResponsemodel.fromJson(Map<String, dynamic> json) => LoginResponsemodel(
        refresh: json["refresh"],
        access: json["access"],
        id: json["id"],
        name: json["name"],
        place: json["place"],
        email: json["email"],
    );

    Map<String, dynamic> toJson() => {
        "refresh": refresh,
        "access": access,
        "id": id,
        "name": name,
        "place": place,
        "email": email,
    };
}
