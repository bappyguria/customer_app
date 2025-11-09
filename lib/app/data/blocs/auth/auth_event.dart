// auth_event.dart
abstract class LoginEvent {}

class LoginRequested extends LoginEvent {
  final String username;
  final String password;
  final int comId;
  LoginRequested({
    required this.username,
    required this.password,
    this.comId = 1,
  });
}

class AuthLogoutRequested extends LoginEvent {}
