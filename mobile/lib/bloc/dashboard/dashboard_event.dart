import 'package:equatable/equatable.dart';

/// Event untuk DashboardBloc.
abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

/// Muat data dashboard.
class DashboardLoadRequested extends DashboardEvent {}

/// Refresh data dashboard.
class DashboardRefreshRequested extends DashboardEvent {}
