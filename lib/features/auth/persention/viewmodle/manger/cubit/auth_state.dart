import 'package:equatable/equatable.dart';
import 'package:zajel_run/features/auth/data/models/register_model/register_model.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class RegisterSuccess extends AuthState {
  final RegisterModel registerModel;

  const RegisterSuccess(this.registerModel);

  @override
  List<Object?> get props => [registerModel];
}

class RegisterLoading extends AuthState {
  const RegisterLoading();
}

class AuthFailure extends AuthState {
  final String message;

  const AuthFailure(this.message);

  @override
  List<Object?> get props => [message];
}
