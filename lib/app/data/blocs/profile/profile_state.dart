import 'package:customer_app/app/data/models/login_response.dart';

abstract class ProfileState {}

class ProfileInitaile extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLodedData extends ProfileState {
  final LoginResponse loginResponse;
  ProfileLodedData({required this.loginResponse});
}

class ProfileLodedError extends ProfileState {
  final String message;
  ProfileLodedError({required this.message});
}
