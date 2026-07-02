import 'package:equatable/equatable.dart';

/// Event untuk AuthBloc.
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Cek status autentikasi saat splash.
class AuthCheckRequested extends AuthEvent {}

/// Login admin.
class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginRequested({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

/// Logout admin.
class AuthLogoutRequested extends AuthEvent {}

/// Update profil admin.
class AuthProfileUpdateRequested extends AuthEvent {
  final String name;
  final String email;
  final String? phone;
  final String? password;
  final String? passwordConfirmation;

  const AuthProfileUpdateRequested({
    required this.name,
    required this.email,
    this.phone,
    this.password,
    this.passwordConfirmation,
  });

  @override
  List<Object?> get props => [name, email, phone, password, passwordConfirmation];
}

/// Muat ulang profil dari API.
class AuthProfileLoadRequested extends AuthEvent {}
