// To parse this JSON data, do
//
//     final registrationResponsemodel = registrationResponsemodelFromJson(jsonString);

import 'dart:convert';

RegistrationResponsemodel registrationResponsemodelFromJson(String str) => RegistrationResponsemodel.fromJson(json.decode(str));

String registrationResponsemodelToJson(RegistrationResponsemodel data) => json.encode(data.toJson());

class RegistrationResponsemodel {
    String? name;
    double? phone;
    String? place;
    int? pincode;
    String? email;
    String? password;

    RegistrationResponsemodel({
        this.name,
        this.phone,
        this.place,
        this.pincode,
        this.email,
        this.password,
    });

    factory RegistrationResponsemodel.fromJson(Map<String, dynamic> json) => RegistrationResponsemodel(
        name: json["name"],
        phone: json["phone"],
        place: json["place"],
        pincode: json["pincode"],
        email: json["email"],
        password: json["password"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "phone": phone,
        "place": place,
        "pincode": pincode,
        "email": email,
        "password": password,
    };
}
