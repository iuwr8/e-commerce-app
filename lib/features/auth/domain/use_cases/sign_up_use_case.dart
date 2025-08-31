import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repositories.dart';

import '../../../../core/failures/failure.dart';

class SignUpUseCase {

  final AuthRepositories _authRepositories;
  SignUpUseCase(this._authRepositories);

  Future<Either<Failure, bool>> call(SignUpRequest data) async {

    return await _authRepositories.sigUp(data);
  }
}