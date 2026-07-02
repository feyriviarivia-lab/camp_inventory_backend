import 'package:equatable/equatable.dart';
import '../../models/equipment_model.dart';

/// Event untuk EquipmentBloc.
abstract class EquipmentEvent extends Equatable {
  const EquipmentEvent();

  @override
  List<Object?> get props => [];
}

/// Muat daftar alat.
class EquipmentLoadRequested extends EquipmentEvent {
  final String? search;
  final String? status;

  const EquipmentLoadRequested({this.search, this.status});

  @override
  List<Object?> get props => [search, status];
}

/// Tambah alat baru.
class EquipmentCreateRequested extends EquipmentEvent {
  final EquipmentModel equipment;

  const EquipmentCreateRequested(this.equipment);

  @override
  List<Object?> get props => [equipment];
}

/// Update alat.
class EquipmentUpdateRequested extends EquipmentEvent {
  final EquipmentModel equipment;

  const EquipmentUpdateRequested(this.equipment);

  @override
  List<Object?> get props => [equipment];
}

/// Hapus alat.
class EquipmentDeleteRequested extends EquipmentEvent {
  final int id;

  const EquipmentDeleteRequested(this.id);

  @override
  List<Object?> get props => [id];
}

/// Muat detail alat.
class EquipmentDetailRequested extends EquipmentEvent {
  final int id;

  const EquipmentDetailRequested(this.id);

  @override
  List<Object?> get props => [id];
}
