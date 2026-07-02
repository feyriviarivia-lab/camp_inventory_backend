import 'package:equatable/equatable.dart';
import '../../models/dashboard_model.dart';

/// State untuk DashboardBloc.
abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

/// State awal dashboard.
class DashboardInitial extends DashboardState {}

/// Sedang memuat data dashboard.
class DashboardLoading extends DashboardState {}

/// Data dashboard berhasil dimuat.
class DashboardLoaded extends DashboardState {
  final DashboardModel dashboard;

  const DashboardLoaded(this.dashboard);

  @override
  List<Object?> get props => [dashboard];
}

/// Gagal memuat dashboard.
class DashboardFailure extends DashboardState {
  final String message;

  const DashboardFailure(this.message);

  @override
  List<Object?> get props => [message];
}
