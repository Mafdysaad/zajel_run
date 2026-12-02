import 'package:equatable/equatable.dart';
import 'package:zajel_run/features/auth/data/models/login_model/login_model.dart';
import 'package:zajel_run/features/auth/data/models/register_model/register_model.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

// Register
class RegisterLoading extends AuthState {
  const RegisterLoading();
}

class RegisterSuccess extends AuthState {
  final RegisterModel registerModel;

  const RegisterSuccess(this.registerModel);

  @override
  List<Object?> get props => [registerModel];
}

// Login
class LoginLoading extends AuthState {
  const LoginLoading();
}

class LoginSuccess extends AuthState {
  final LoginModel loginModel;

  const LoginSuccess(this.loginModel);

  @override
  List<Object?> get props => [loginModel];
}

// OTP
class VerifyOtpLoading extends AuthState {
  const VerifyOtpLoading();
}

class VerifyOtpSuccess extends AuthState {
  const VerifyOtpSuccess();
}

// Forgot Password
class ForgotPasswordLoading extends AuthState {
  const ForgotPasswordLoading();
}

class ForgotPasswordSuccess extends AuthState {
  const ForgotPasswordSuccess(String message);
}

// Failure
class AuthFailure extends AuthState {
  final String message;

  const AuthFailure(this.message);

  @override
  List<Object?> get props => [message];
}
