import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/kue.dart';
import '../providers/kue_provider.dart';
import '../widgets/kartu_kue.dart';
import 'detail_kue_screen.dart';
import 'form_kue_screen.dart';
import 'ringkasan_pesanan_screen.dart';

class KatalogScreen extends StatefulWidget {
  const KatalogScreen({super.key});

  @override
  State<KatalogScreen> createState() => _KatalogScreenState();
}

class _KatalogScreenState extends State<KatalogScreen> {
  String _jenisDipilih = 'Semua';

  static const List<String> _filterJenis = [
    'Semua',
    ...Kue.daftarJenis,
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<KueProvider>().muatData();
    });
  }

  Future<void> _konfirmasiHapus(BuildContext context, Kue kue) async {
    if (kue.id == null) return;
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Kue'),
        content: Text('Yakin ingin menghapus "${kue.nama}" dari katalog?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (yakin == true && context.mounted) {
      await context.read<KueProvider>().hapus(kue.id!);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('"${kue.nama}" berhasil dihapus')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KueKu Jambi'),
        actions: [
          Consumer<KueProvider>(
            builder: (context, provider, _) {
              final total = provider.totalItemPesanan;
              return IconButton(
                tooltip: 'Ringkasan Pesanan',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RingkasanPesananScreen(),
                    ),
                  );
                },
                icon: Badge(
                  isLabelVisible: total > 0,
                  label: Text('$total'),
                  child: const Icon(Icons.shopping_bag_outlined),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _filterJenis.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final jenis = _filterJenis[index];
                final aktif = _jenisDipilih == jenis;
                return ChoiceChip(
                  label: Text(jenis),
                  selected: aktif,
                  onSelected: (_) => setState(() => _jenisDipilih = jenis),
                );
              },
            ),
          ),
          Expanded(
            child: Consumer<KueProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (provider.errorMessage != null) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(provider.errorMessage!, textAlign: TextAlign.center),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: () => provider.muatData(),
                            child: const Text('Coba Lagi'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final listTampil = _jenisDipilih == 'Semua'
                    ? provider.daftarKue
                    : provider.daftarKue
                        .where((item) => item.jenis == _jenisDipilih)
                        .toList();

                if (listTampil.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        _jenisDipilih == 'Semua'
                            ? 'Belum ada data kue.\nTekan tombol + untuk menambahkan.'
                            : 'Belum ada kue untuk jenis "$_jenisDipilih".',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () => provider.muatData(),
                  child: ListView.builder(
                    itemCount: listTampil.length,
                    itemBuilder: (context, index) {
                      final kue = listTampil[index];
                      return KartuKue(
                        kue: kue,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailKueScreen(kueId: kue.id!),
                            ),
                          );
                        },
                        onEdit: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FormKueScreen(kueEdit: kue),
                            ),
                          );
                        },
                        onDelete: () => _konfirmasiHapus(context, kue),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormKueScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}