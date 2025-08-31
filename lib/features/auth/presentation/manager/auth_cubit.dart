import 'package:ecommerce_app/core/failures/failures.dart';
import 'package:ecommerce_app/core/services/web_service.dart';
import 'package:ecommerce_app/features/auth/data/data_source/auth_interface_data_source.dart';
import 'package:ecommerce_app/features/auth/data/repositoies_imp/auth_repositories_imp.dart';
import 'package:ecommerce_app/features/auth/domain/entities/sign_up_request.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repositories.dart';
import 'package:ecommerce_app/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../../../core/services/snack_bar_service.dart';
import '../../domain/entities/sign_in_request.dart';
import '../../domain/use_cases/sign_up_use_case.dart';

part 'auth_states.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(const InitialAuthState());

  final WebServices _services = WebServices();

  TextEditingController signInEmail = TextEditingController();
  TextEditingController signInPassword = TextEditingController();

  TextEditingController signUpName = TextEditingController();
  TextEditingController signUpEmail = TextEditingController();
  TextEditingController signUpPassword = TextEditingController();
  TextEditingController signUpPhone = TextEditingController();

  late SignUpUseCase _signUpUseCase;
  late SignInUseCase _signInUseCase;
  late AuthRepositories _authRepositories;
  late AuthInterfaceDataSource _authInterfaceDataSource;

  Future<bool> signIn() async {
    /// DI | dependency Injection
    _authInterfaceDataSource = RemoteAuthDataSource(_services.freeDio);
    _authRepositories = AuthRepositoriesImp(_authInterfaceDataSource);
    _signInUseCase = SignInUseCase(_authRepositories);

    SignInRequest data = SignInRequest(
      email: signInEmail.text,
      password: signInPassword.text,
    );

    EasyLoading.show();

    final result = await _signInUseCase.call(data);

    return result.fold(
      (fail) {
        var error = fail as ServerFailure;

        SnackBarService.showErrorMessage(error.message ?? "");
        EasyLoading.dismiss();
        emit(const ErrorSingInState());
        return Future.value(false);
      },
      (data) {
        _services.setMobileToken(data.token);
        EasyLoading.dismiss();
        emit(const SuccessSingInState());
        SnackBarService.showSuccessMessage("Logged in successfully");
        return Future.value(true);
      },
    );
  }

  Future<bool> signUp() async {
    /// DI | dependency Injection
    _authInterfaceDataSource = RemoteAuthDataSource(_services.freeDio);
    _authRepositories = AuthRepositoriesImp(_authInterfaceDataSource);
    _signUpUseCase = SignUpUseCase(_authRepositories);

    SignUpRequest data = SignUpRequest(
      name: signUpName.text,
      email: signUpEmail.text,
      password: signUpPassword.text,
      phone: signUpPhone.text,
    );

    EasyLoading.show();

    final result = await _signUpUseCase.call(data);

    return result.fold(
      (fail) {
        var error = fail as ServerFailure;

        SnackBarService.showErrorMessage(error.message ?? "");
        EasyLoading.dismiss();
        emit(const ErrorSingUpState());
        return Future.value(false);
      },
      (data) {
        EasyLoading.dismiss();
        emit(const SuccessSingUpState());
        SnackBarService.showSuccessMessage("Account successfully created");
        return Future.value(true);
      },
    );
  }
}
