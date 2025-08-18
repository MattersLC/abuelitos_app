import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:abuelitos_app/features/auth/domain/entities/user.dart';
import 'package:abuelitos_app/features/auth/domain/usecases/user_sign_in.dart';
import 'package:abuelitos_app/features/auth/domain/usecases/user_sign_up.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignIn _userSignIn;
  final UserSignUp _userSignUp;
  AuthBloc({required UserSignIn userSignIn, required UserSignUp userSignUp})
      : _userSignIn = userSignIn,
        _userSignUp = userSignUp,
        super(AuthInitial()) {
    on<AuthSignInEvent>(_onAuthSignIn);
    on<AuthSignUpEvent>(_onAuthSignUp);
  }

  void _onAuthSignIn(AuthSignInEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await _userSignIn(UserSignInParams(
      email: event.email,
      password: event.password,
    ));

    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) => emit(AuthSuccess(user)),
    );
  }

  void _onAuthSignUp(AuthSignUpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await _userSignUp(UserSignUpParams(
      email: event.email,
      password: event.password,
      name: event.name,
    ));

    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) => emit(AuthSuccess(user)),
    );
  }

}