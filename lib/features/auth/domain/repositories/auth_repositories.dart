import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/failures/failures.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_in_request.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_in_response.dart';

import '../entities/sign_up_request.dart';

abstract class AuthRepositories {

  Future<Either<Failure, SignInResponse>> sigIn(SignInRequest data);
  Future<Either<Failure, bool>> sigUp(SignUpRequest data);

}