import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zajel_run/features/auth/data/models/login_model/login_model.dart';
import 'package:zajel_run/features/auth/domain/usecase/forgot_password_use_case.dart';
import 'package:zajel_run/features/auth/domain/usecase/login_use_case.dart';
import 'package:zajel_run/features/auth/domain/usecase/register_use_case.dart';
import 'package:zajel_run/features/auth/domain/usecase/verifyResetOtp_use_cas.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final RegisterUseCase registerUseCase;
  final LoginUseCase loginUseCase;
  final ForgotPasswordUseCase forgotPasswordUseCase;
  final VerifyresetotpUseCas verifyresetotpUseCas;
  AuthCubit({
    required this.registerUseCase,
    required this.loginUseCase,
    required this.forgotPasswordUseCase,
    required this.verifyresetotpUseCas,
  }) : super(const AuthInitial());

  Future<void> register(Object data) async {
    emit(const RegisterLoading());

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

  Future<void> login(Object data) async {
    emit(const LoginLoading());

    final result = await loginUseCase(data);

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (loginModel) {
        emit(LoginSuccess(loginModel));
      },
    );
  }

  Future<void> forgotPassword(Object data) async {
    emit(const ForgotPasswordLoading());

    final result = await forgotPasswordUseCase(data);

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (message) {
        emit(ForgotPasswordSuccess(message));
      },
    );
  }

  Future<void> verifyResetOtp(Object data) async {
    emit(const VerifyOtpLoading());

    final result = await verifyresetotpUseCas(data);

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (respons) {
        emit(VerifyOtpSuccess());
      },
    );
  }
}
