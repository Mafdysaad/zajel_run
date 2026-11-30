part of 'auth_cubit.dart';

@immutable
sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  // final UserEntity user;

  // const AuthAuthenticated(this.user);
}

class AuthRegistered extends AuthState {
  final RegisterModel result;
  const AuthRegistered(this.result);
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthPasswordResetSent extends AuthState {
  final String message;

  const AuthPasswordResetSent(this.message);
}

class AuthPasswordResetCompleted extends AuthState {
  const AuthPasswordResetCompleted();
}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}
