import 'package:equatable/equatable.dart';
import '../../models/equipment_model.dart';

/// State untuk EquipmentBloc.
abstract class EquipmentState extends Equatable {
  const EquipmentState();

  @override
  List<Object?> get props => [];
}

/// State awal alat.
class EquipmentInitial extends EquipmentState {}

/// Sedang memuat alat.
class EquipmentLoading extends EquipmentState {}

/// Daftar alat berhasil dimuat.
class EquipmentLoaded extends EquipmentState {
  final List<EquipmentModel> equipments;

  const EquipmentLoaded(this.equipments);

  @override
  List<Object?> get props => [equipments];
}

/// Detail alat berhasil dimuat.
class EquipmentDetailLoaded extends EquipmentState {
  final EquipmentModel equipment;

  const EquipmentDetailLoaded(this.equipment);

  @override
  List<Object?> get props => [equipment];
}

/// Operasi alat berhasil.
class EquipmentSuccess extends EquipmentState {
  final String message;

  const EquipmentSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

/// Operasi alat gagal.
class EquipmentFailure extends EquipmentState {
  final String message;

  const EquipmentFailure(this.message);

  @override
  List<Object?> get props => [message];
}
