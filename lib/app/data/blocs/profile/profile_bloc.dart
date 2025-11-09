import 'package:customer_app/app/data/blocs/profile/profile_event.dart';
import 'package:customer_app/app/data/blocs/profile/profile_state.dart';
import 'package:customer_app/app/data/repositories/repositore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final AuthRepository authRepository;
  ProfileBloc({required this.authRepository}) : super(ProfileInitaile()) {
    on<ProfileDataRequest>((event, emit) async {
      emit(ProfileLoading());
      try {
        final data = await authRepository.getProfile();
        if (data == null) {
          emit(ProfileLodedError(message: 'No Profile Data'));
          return;
        }
        emit(ProfileLodedData(loginResponse: data));
      } catch (e) {
        emit(ProfileLodedError(message: 'Error $e'));
      }
    });
  }
}
