import 'package:dio/dio.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_in_request.dart';

import '../../domain/entities/sign_up_request.dart';

abstract class AuthInterfaceDataSource {
  Future<Response> signIn(SignInRequest data);

  Future<Response> signUp(SignUpRequest data);
}

class RemoteAuthDataSource implements AuthInterfaceDataSource {
  final Dio _dio;

  RemoteAuthDataSource(this._dio);

  @override
  Future<Response> signIn(SignInRequest data) async {
    return await _dio.post(
      "/api/v1/auth/signin",
      data: data.toJson(),
    );
  }

  @override
  Future<Response> signUp(SignUpRequest data) async {
    return await _dio.post(
      "/api/v1/auth/signup",
      data: data.toJson(),
    );
  }
}

class FirebaseAuthDataSource implements AuthInterfaceDataSource {
  @override
  Future<Response> signIn(SignInRequest data) async {
    // TODO: implement signIn
    throw UnimplementedError();
  }

  @override
  Future<Response> signUp(SignUpRequest data) {
    // TODO: implement signUp
    throw UnimplementedError();
  }
}
