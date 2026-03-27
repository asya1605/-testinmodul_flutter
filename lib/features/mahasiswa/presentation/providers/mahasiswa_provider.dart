import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:testinmodul/core/services/local_storage_service.dart';
import 'package:testinmodul/features/mahasiswa/data/models/mahasiswa_model.dart';
import 'package:testinmodul/features/mahasiswa/data/repositories/mahasiswa_repository.dart';

final mahasiswaRepositoryProvider = Provider<MahasiswaRepository>((ref) {
  return MahasiswaRepository();
});

class MahasiswaNotifier
    extends StateNotifier<AsyncValue<List<MahasiswaModel>>> {

  final MahasiswaRepository _repository;
  final LocalStorageService _storage;

  MahasiswaNotifier(this._repository, this._storage)
      : super(const AsyncValue.loading()) {
    loadMahasiswa();
  }

  Future<void> loadMahasiswa() async {
    try {
      final data = await _repository.getMahasiswaList();
      state = AsyncValue.data(data);
    } catch (e, s) {
      state = AsyncValue.error(e, s);
    }
  }

  Future<void> refresh() async {
    await loadMahasiswa();
  }

  /// simpan mahasiswa ke local storage
  Future<void> saveSelectedMahasiswa(MahasiswaModel mahasiswa) async {
    await _storage.addUserToSavedList(
      userId: mahasiswa.nim,
      username: mahasiswa.nama,
    );
  }

  /// hapus satu data
  Future<void> removeSavedUser(String userId) async {
    await _storage.removeSavedUser(userId);
  }

  /// hapus semua
  Future<void> clearSavedUsers() async {
    await _storage.clearSavedUsers();
  }
}

final mahasiswaNotifierProvider =
StateNotifierProvider.autoDispose<
    MahasiswaNotifier,
    AsyncValue<List<MahasiswaModel>>>((ref) {

  final repository = ref.watch(mahasiswaRepositoryProvider);
  final storage = ref.watch(localStorageServiceProvider);

  return MahasiswaNotifier(repository, storage);
});

final savedUsersProvider =
FutureProvider<List<Map<String, String>>>((ref) async {

  final storage = ref.watch(localStorageServiceProvider);

  return storage.getSavedUsers();
});