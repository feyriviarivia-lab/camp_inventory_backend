import 'package:equatable/equatable.dart';
import '../../models/user_model.dart';

/// State untuk AuthBloc.
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// State awal / belum dicek.
class AuthInitial extends AuthState {}

/// Sedang memproses autentikasi.
class AuthLoading extends AuthState {}

/// User sudah login.
class AuthAuthenticated extends AuthState {
  final UserModel user;

  const AuthAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

/// User belum login.
class AuthUnauthenticated extends AuthState {}

/// Login gagal.
class AuthFailure extends AuthState {
  final String message;

  const AuthFailure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Profil berhasil diupdate.
class AuthProfileUpdated extends AuthState {
  final UserModel user;
  final String message;

  const AuthProfileUpdated({required this.user, required this.message});

  @override
  List<Object?> get props => [user, message];
}
