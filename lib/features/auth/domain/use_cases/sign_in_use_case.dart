import 'package:dartz/dartz.dart';

import '/core/failures/failures.dart';

import '../../domain/entities/sign_in_request.dart';
import '../../domain/entities/sign_in_response.dart';
import '../../domain/repositories/auth_repositories.dart';


class SignInUseCase {

  final AuthRepositories _authRepositories;


  SignInUseCase(this._authRepositories);

  Future<Either<Failure, SignInResponse>> call(SignInRequest data) async {
    return await _authRepositories.sigIn(data);
  }

}