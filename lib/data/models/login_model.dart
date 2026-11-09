class LoginModel {
  final bool success;
  final String message;
  final LoginData? data;

  LoginModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? LoginData.fromJson(json['data'])
          : null,
    );
  }
}

class LoginData {
  final String? accessToken;
  final String? refreshToken;
  final String? tokenType;
  final int? expiresIn;
  final UserModel? user;

  LoginData({
    this.accessToken,
    this.refreshToken,
    this.tokenType,
    this.expiresIn,
    this.user,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      accessToken: json['access_token'],
      refreshToken: json['refresh_token'],
      tokenType: json['token_type'],
      expiresIn: json['expires_in'],
      user: json['user'] != null
          ? UserModel.fromJson(json['user'])
          : null,
    );
  }
}

class UserModel {
  final String? uuid;
  final String? firstName;
  final String? lastName;
  final String? gmail;
  final String? address;
  final String? base64Image;
  final bool? isVerified;

  UserModel({
    this.uuid,
    this.firstName,
    this.lastName,
    this.gmail,
    this.address,
    this.base64Image,
    this.isVerified,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uuid: json['uuid'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      gmail: json['gmail'],
      address: json['address'],
      base64Image: json['base64Image'],
      isVerified: json['is_verified'],
    );
  }
}