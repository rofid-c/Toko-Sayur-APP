import 'package:flutter/material.dart';

import '../../core/components/app_back_button.dart';
import '../../core/constants/constants.dart';
import 'components/faq_item.dart';

class FAQPage extends StatelessWidget {
  const FAQPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('FAQ'),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(AppDefaults.padding),
        child: Column(
          children: [
            TitleAndParagraph(
                title: '1. Berapa lama waktu pengiriman?',
                paragraph:
                    '''Waktu pengiriman bervariasi tergantung lokasi Anda. Untuk area dalam kota, estimasi pengiriman adalah 1-2 jam setelah pesanan dikonfirmasi. Untuk area di luar kota, estimasi bisa memakan waktu hingga 1 hari.'''),
            TitleAndParagraph(
                title: '2. Bagaimana cara memesan?',
                paragraph:
                    '''Pilih produk yang Anda inginkan, masukkan ke dalam keranjang, lalu lanjutkan ke halaman checkout. Isi alamat pengiriman Anda dan pilih metode pembayaran. Setelah pembayaran berhasil, pesanan Anda akan segera kami proses.'''),
            TitleAndParagraph(
                title: '3. Bagaimana sistem pengembalian dana (refund)?',
                paragraph:
                    '''Jika Anda menerima produk yang rusak atau tidak sesuai pesanan, Anda dapat mengajukan pengembalian dana dalam waktu 1x24 jam setelah barang diterima. Hubungi layanan pelanggan kami dengan menyertakan foto produk sebagai bukti. Dana akan dikembalikan ke saldo akun Anda atau metode pembayaran asli.'''),
            TitleAndParagraph(
                title: '4. Apakah produk yang dijual dijamin segar?',
                paragraph:
                    '''Tentu saja. Kami bekerja sama langsung dengan petani lokal dan pemasok terpercaya untuk memastikan semua sayur, buah, dan produk lainnya yang kami kirimkan dalam kondisi segar dan berkualitas tinggi.'''),
          ],
        ),
      ),
    );
  }
}
