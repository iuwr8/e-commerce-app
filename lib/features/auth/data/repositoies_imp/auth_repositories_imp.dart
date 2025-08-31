import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/failures/failures.dart';
import 'package:ecommerce_app/features/auth/data/models/sign_in_model.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';

import '../data_source/auth_interface_data_source.dart';
import '/core/failures/failure.dart';

import '../../domain/entities/sign_in_request.dart';
import '../../domain/entities/sign_in_response.dart';
import '../../domain/repositories/auth_repositories.dart';

class AuthRepositoriesImp implements AuthRepositories {
  final AuthInterfaceDataSource _authInterfaceDataSource;

  AuthRepositoriesImp(this._authInterfaceDataSource);

  @override
  Future<Either<Failure, SignInResponse>> sigIn(SignInRequest data) async {
    try {
      final response = await _authInterfaceDataSource.signIn(data);

      if (response.statusCode == 200) {
        var data = SignInModel.fromJson(response.data);
        return Right(data);
      } else {
        return Left(
          ServerFailure(
            statusCode: response.statusCode.toString(),
            message: response.data["message"],
          ),
        );
      }
    } on DioException catch (dioException) {
      return Left(
        ServerFailure(statusCode: dioException.response!.statusCode.toString()),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> sigUp(SignUpRequest data) async {
    try {
      final response = await _authInterfaceDataSource.signUp(data);

      if (response.statusCode == 201) {
        return const Right(true);
      } else {
        return Left(
          ServerFailure(
            statusCode: response.statusCode.toString(),
            message: response.data["message"],
          ),
        );
      }
    } on DioException catch (dioException) {
      return Left(
        ServerFailure(
          statusCode: dioException.response!.statusCode.toString(),
          message: dioException.response!.data["message"],
        ),
      );
    }
  }
}
