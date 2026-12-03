class ProfileModel {
    ProfileModel({
        required this.success,
        required this.message,
        required this.data,
    });

    final bool? success;
    final String? message;
    final Data? data;

    factory ProfileModel.fromJson(Map<String, dynamic> json){
        return ProfileModel(
            success: json["success"],
            message: json["message"],
            data: json["data"] == null ? null : Data.fromJson(json["data"]),
        );
    }

}

class Data {
    Data({
        required this.uuid,
        required this.firstName,
        required this.lastName,
        required this.address,
        required this.base64Image,
        required this.gmail,
        required this.isVerified,
        required this.createAt,
        required this.updateAt,
    });

    final String? uuid;
    final String? firstName;
    final String? lastName;
    final String? address;
    final String? base64Image;
    final String? gmail;
    final bool? isVerified;
    final DateTime? createAt;
    final DateTime? updateAt;

    factory Data.fromJson(Map<String, dynamic> json){
        return Data(
            uuid: json["uuid"],
            firstName: json["first_name"],
            lastName: json["last_name"],
            address: json["address"],
            base64Image: json["base64Image"],
            gmail: json["gmail"],
            isVerified: json["is_verified"],
            createAt: DateTime.tryParse(json["create_At"] ?? ""),
            updateAt: DateTime.tryParse(json["update_At"] ?? ""),
        );
    }

}
