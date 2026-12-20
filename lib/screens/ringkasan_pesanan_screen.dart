import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/kue_provider.dart';

class RingkasanPesananScreen extends StatelessWidget {
  const RingkasanPesananScreen({super.key});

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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ringkasan Pesanan'),
      ),
      body: Consumer<KueProvider>(
        builder: (context, provider, _) {
          final items = provider.itemPesanan;

          if (items.isEmpty) {
            return const Center(
              child: Text('Belum ada kue yang dipilih untuk dipesan.'),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final kue = items[index];
                    final subtotal = kue.harga * kue.jumlahPesan;
                    return ListTile(
                      title: Text(kue.nama),
                      subtitle: Text(
                        '${kue.jenis} • ${_formatRupiah(kue.harga)} x ${kue.jumlahPesan}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () => provider.aturJumlahPesan(
                              kue,
                              kue.jumlahPesan - 1,
                            ),
                          ),
                          Text('${kue.jumlahPesan}'),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: kue.jumlahPesan < kue.stok
                                ? () => provider.aturJumlahPesan(
                                      kue,
                                      kue.jumlahPesan + 1,
                                    )
                                : null,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _formatRupiah(subtotal),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total Item'),
                        Text('${provider.totalItemPesanan} pcs'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Harga',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          _formatRupiah(provider.totalHargaPesanan),
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Ringkasan pesanan siap dicatat.'),
                            ),
                          );
                        },
                        child: const Text('Konfirmasi Pesanan'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}