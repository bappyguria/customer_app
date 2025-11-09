import 'package:customer_app/app/data/models/login_response.dart';
import 'package:customer_app/app/data/repositories/repositore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;

  LoginBloc({required this.authRepository}) : super(LoginInitial()) {
    on<LoginRequested>((event, state) async {
      emit(LoginLoading());
      try {
        final LoginResponse loginResponse = await authRepository.login(
          event.username,
          event.password,
        );
        emit(LoginSuccess(loginResponse: loginResponse,));
      } catch (e) {
        emit(LoginFailure('Login Error $e'));
      }
    });
  }
}
