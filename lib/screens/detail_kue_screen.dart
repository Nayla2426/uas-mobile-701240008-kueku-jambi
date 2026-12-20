import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/kue.dart';
import '../providers/kue_provider.dart';
import 'form_kue_screen.dart';

class DetailKueScreen extends StatelessWidget {
  final int kueId;

  const DetailKueScreen({super.key, required this.kueId});

  String _formatRupiah(int angka) {
    final s = angka.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return 'Rp $buf';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<KueProvider>(
      builder: (context, provider, _) {
        Kue? kue;
        for (final item in provider.daftarKue) {
          if (item.id == kueId) {
            kue = item;
            break;
          }
        }

        if (kue == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Detail Kue')),
            body: const Center(child: Text('Data kue tidak ditemukan.')),
          );
        }

        final itemKue = kue;

        return Scaffold(
          appBar: AppBar(
            title: Text(itemKue.nama),
            actions: [
              IconButton(
                tooltip: 'Edit Kue',
                icon: const Icon(Icons.edit),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FormKueScreen(kueEdit: itemKue),
                    ),
                  );
                },
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Chip(label: Text(itemKue.jenis)),
                const SizedBox(height: 12),
                Text(
                  itemKue.nama,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  _formatRupiah(itemKue.harga),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text('Stok tersedia: ${itemKue.stok}'),
                const SizedBox(height: 16),
                Text(
                  'Deskripsi',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  itemKue.deskripsi.isEmpty
                      ? 'Belum ada deskripsi untuk kue ini.'
                      : itemKue.deskripsi,
                ),
                const Spacer(),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Jumlah Pesanan'),
                              Text(
                               'Subtotal: ${_formatRupiah(itemKue.harga * itemKue.jumlahPesan)}',
                               style: const TextStyle(fontWeight: FontWeight.w600),
                               overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton.filledTonal(
                              onPressed: itemKue.jumlahPesan > 0
                                  ? () => provider.aturJumlahPesan(
                                        itemKue,
                                        itemKue.jumlahPesan - 1,
                                      )
                                  : null,
                              icon: const Icon(Icons.remove),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                '${itemKue.jumlahPesan}',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                            IconButton.filled(
                              onPressed: itemKue.jumlahPesan < itemKue.stok
                                  ? () => provider.aturJumlahPesan(
                                        itemKue,
                                        itemKue.jumlahPesan + 1,
                                      )
                                  : null,
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}