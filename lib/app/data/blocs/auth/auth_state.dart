import 'package:customer_app/app/data/models/login_response.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final LoginResponse loginResponse;
  LoginSuccess({required this.loginResponse});
}

class LoginFailure extends LoginState {
  final String message;
  LoginFailure(this.message);
}
