import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zajel_run/features/auth/domain/usecase/register_use_case.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final RegisterUseCase registerUseCase;

  AuthCubit({required this.registerUseCase}) : super(const AuthInitial());

  Future<void> register(Object data) async {
    if (state is AuthLoading) return;

    emit(const AuthLoading());

    final result = await registerUseCase(data);

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (registerModel) {
        emit(RegisterSuccess(registerModel));
      },
    );
  }
}
