import 'package:flutter/foundation.dart';
import '../models/kue.dart';
import '../services/database_helper.dart';

class KueProvider extends ChangeNotifier {
  final DatabaseHelper _db = DatabaseHelper.instance;

  List<Kue> _daftarKue = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Kue> get daftarKue => _daftarKue;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Kue> get itemPesanan =>
      _daftarKue.where((item) => item.jumlahPesan > 0).toList();

  int get totalItemPesanan =>
      itemPesanan.fold(0, (sum, item) => sum + item.jumlahPesan);

  int get totalHargaPesanan =>
      itemPesanan.fold(0, (sum, item) => sum + (item.harga * item.jumlahPesan));

  Future<void> muatData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _daftarKue = await _db.ambilSemuaKue();
    } catch (e) {
      _errorMessage = 'Gagal memuat data kue: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> tambah(Kue kue) async {
    await _db.tambahKue(kue);
    await muatData();
  }

  Future<void> ubah(Kue kue) async {
    await _db.ubahKue(kue);
    await muatData();
  }

  Future<void> hapus(int id) async {
    await _db.hapusKue(id);
    await muatData();
  }

  Future<void> aturJumlahPesan(Kue kue, int jumlahBaru) async {
    if (kue.id == null) return;
    final batasAman = jumlahBaru.clamp(0, kue.stok);
    final diperbarui = kue.copyWith(jumlahPesan: batasAman);
    await _db.ubahKue(diperbarui);
    await muatData();
  }
}