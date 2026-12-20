import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/kue.dart';
import '../providers/kue_provider.dart';

class FormKueScreen extends StatefulWidget {
  final Kue? kueEdit;

  const FormKueScreen({super.key, this.kueEdit});

  @override
  State<FormKueScreen> createState() => _FormKueScreenState();
}

class _FormKueScreenState extends State<FormKueScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaController;
  late final TextEditingController _hargaController;
  late final TextEditingController _stokController;
  late final TextEditingController _deskripsiController;
  late String _jenisDipilih;
  bool _menyimpan = false;

  bool get _isEdit => widget.kueEdit != null;

  @override
  void initState() {
    super.initState();
    final edit = widget.kueEdit;
    _namaController = TextEditingController(text: edit?.nama ?? '');
    _hargaController = TextEditingController(
      text: edit != null ? edit.harga.toString() : '',
    );
    _stokController = TextEditingController(
      text: edit != null ? edit.stok.toString() : '',
    );
    _deskripsiController = TextEditingController(text: edit?.deskripsi ?? '');
    _jenisDipilih = edit?.jenis ?? Kue.daftarJenis.first;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _hargaController.dispose();
    _stokController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _menyimpan = true);

    final nama = _namaController.text.trim();
    final harga = int.parse(_hargaController.text.trim());
    final stok = int.parse(_stokController.text.trim());
    final deskripsi = _deskripsiController.text.trim();

    final provider = context.read<KueProvider>();

    try {
      if (_isEdit) {
        final dataBaru = widget.kueEdit!.copyWith(
          nama: nama,
          jenis: _jenisDipilih,
          harga: harga,
          stok: stok,
          deskripsi: deskripsi,
        );
        await provider.ubah(dataBaru);
      } else {
        final dataBaru = Kue(
          nama: nama,
          jenis: _jenisDipilih,
          harga: harga,
          stok: stok,
          deskripsi: deskripsi,
          jumlahPesan: 0,
        );
        await provider.tambah(dataBaru);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isEdit ? 'Data kue diperbarui' : 'Kue baru ditambahkan',
            ),
          ),
        );
        Navigator.pop(context);
      }
    } finally {
      if (mounted) setState(() => _menyimpan = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Kue' : 'Tambah Kue'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Kue',
                  border: OutlineInputBorder(),
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Nama kue wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _jenisDipilih,
                decoration: const InputDecoration(
                  labelText: 'Jenis Kue',
                  border: OutlineInputBorder(),
                ),
                items: Kue.daftarJenis
                    .map(
                      (jenis) => DropdownMenuItem(
                        value: jenis,
                        child: Text(jenis),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _jenisDipilih = val);
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _hargaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Harga (Rp)',
                  border: OutlineInputBorder(),
                ),
                validator: (val) {
                  final angka = int.tryParse(val?.trim() ?? '');
                  if (angka == null || angka <= 0) {
                    return 'Masukkan harga lebih dari 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _stokController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Stok',
                  border: OutlineInputBorder(),
                ),
                validator: (val) {
                  final angka = int.tryParse(val?.trim() ?? '');
                  if (angka == null || angka < 0) {
                    return 'Stok tidak boleh negatif';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _deskripsiController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi (opsional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 22),
              FilledButton(
                onPressed: _menyimpan ? null : _simpan,
                child: Text(_menyimpan ? 'Menyimpan...' : 'Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}