import 'package:ecommerce_app/features/auth/domain/entities/sign_in_response.dart';

class SignInModel extends SignInResponse {
  SignInModel({
    required super.name,
    required super.email,
    required super.token,
  });

  factory SignInModel.fromJson(Map<String, dynamic> json) {
    return SignInModel(
      name: json["user"]["name"],
      email: json["user"]["email"],
      token: json["token"],
    );
  }
}
