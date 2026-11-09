
class SignupModel {
  final bool success;
  final String message;
  final SignupData? data;

  SignupModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory SignupModel.fromJson(Map<String, dynamic> json) {
    return SignupModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? SignupData.fromJson(json['data'])
          : null,
    );
  }
}

class SignupData {
  final String? gmail;
  final String? uuid;

  SignupData({
    this.gmail,
    this.uuid,
  });

  factory SignupData.fromJson(Map<String, dynamic> json) {
    return SignupData(
      gmail: json['gmail'],
      uuid: json['uuid'],
    );
  }
}
