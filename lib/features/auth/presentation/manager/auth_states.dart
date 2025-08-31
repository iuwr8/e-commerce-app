part of "auth_cubit.dart";

abstract class AuthStates {
  const AuthStates();
}

class InitialAuthState extends AuthStates {
  const InitialAuthState();
}

class SuccessSingInState extends AuthStates {
  const SuccessSingInState();
}

class ErrorSingInState extends AuthStates {
  const ErrorSingInState();
}

class SuccessSingUpState extends AuthStates {
  const SuccessSingUpState();
}

class ErrorSingUpState extends AuthStates {
  const ErrorSingUpState();
}