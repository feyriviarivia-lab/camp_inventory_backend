import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/equipment_repository.dart';
import 'equipment_event.dart';
import 'equipment_state.dart';

/// BLoC manajemen CRUD alat camping.
class EquipmentBloc extends Bloc<EquipmentEvent, EquipmentState> {
  final EquipmentRepository _repository;
  String? _lastSearch;
  String? _lastStatus;

  EquipmentBloc(this._repository) : super(EquipmentInitial()) {
    on<EquipmentLoadRequested>(_onLoad);
    on<EquipmentCreateRequested>(_onCreate);
    on<EquipmentUpdateRequested>(_onUpdate);
    on<EquipmentDeleteRequested>(_onDelete);
    on<EquipmentDetailRequested>(_onDetail);
  }

  /// Muat daftar alat.
  Future<void> _onLoad(
    EquipmentLoadRequested event,
    Emitter<EquipmentState> emit,
  ) async {
    _lastSearch = event.search;
    _lastStatus = event.status;
    emit(EquipmentLoading());
    try {
      final equipments = await _repository.getEquipments(
        search: event.search,
        status: event.status,
      );
      emit(EquipmentLoaded(equipments));
    } catch (e) {
      emit(EquipmentFailure(e.toString()));
    }
  }

  /// Tambah alat baru.
  Future<void> _onCreate(
    EquipmentCreateRequested event,
    Emitter<EquipmentState> emit,
  ) async {
    emit(EquipmentLoading());
    try {
      await _repository.createEquipment(event.equipment);
      emit(const EquipmentSuccess('Alat berhasil ditambahkan.'));
      add(EquipmentLoadRequested(search: _lastSearch, status: _lastStatus));
    } catch (e) {
      emit(EquipmentFailure(e.toString()));
    }
  }

  /// Update alat.
  Future<void> _onUpdate(
    EquipmentUpdateRequested event,
    Emitter<EquipmentState> emit,
  ) async {
    emit(EquipmentLoading());
    try {
      await _repository.updateEquipment(event.equipment);
      emit(const EquipmentSuccess('Alat berhasil diperbarui.'));
      add(EquipmentLoadRequested(search: _lastSearch, status: _lastStatus));
    } catch (e) {
      emit(EquipmentFailure(e.toString()));
    }
  }

  /// Hapus alat.
  Future<void> _onDelete(
    EquipmentDeleteRequested event,
    Emitter<EquipmentState> emit,
  ) async {
    emit(EquipmentLoading());
    try {
      await _repository.deleteEquipment(event.id);
      emit(const EquipmentSuccess('Alat berhasil dihapus.'));
      add(EquipmentLoadRequested(search: _lastSearch, status: _lastStatus));
    } catch (e) {
      emit(EquipmentFailure(e.toString()));
    }
  }

  /// Muat detail alat.
  Future<void> _onDetail(
    EquipmentDetailRequested event,
    Emitter<EquipmentState> emit,
  ) async {
    emit(EquipmentLoading());
    try {
      final equipment = await _repository.getEquipment(event.id);
      emit(EquipmentDetailLoaded(equipment));
    } catch (e) {
      emit(EquipmentFailure(e.toString()));
    }
  }
}
