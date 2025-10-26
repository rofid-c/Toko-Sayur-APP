import '../models/dummy_bundle_model.dart';
import '../models/dummy_product_model.dart';

class Dummy {
  /// List Of Dummy Products
  static List<ProductModel> products = [
    ProductModel(
      name: 'Pisang',
      weight: '800 gm',
      cover: 'assets/images/product08.png',
      images: ['assets/images/product08.png'],
      price: 15,
      mainPrice: 20,
    ),
    ProductModel(
      name: 'Anggur',
      weight: '500 gm',
      cover: 'assets/images/product01.png',
      images: ['assets/images/product01.png'],
      price: 10,
      mainPrice: 15,
    ),
    ProductModel(
      name: 'Ceri',
      weight: '1 Kg',
      cover: 'assets/images/product02.png',
      images: ['assets/images/product02.png'],
      price: 10,
      mainPrice: 20,
    ),
    ProductModel(
      name: 'Stroberi',
      weight: '1 Kg',
      cover: 'assets/images/product03.png',
      images: ['assets/images/product03.png'],
      price: 17,
      mainPrice: 20,
    ),
    ProductModel(
      name: 'Mangga',
      weight: '1 Kg',
      cover: 'assets/images/product04.png',
      images: ['assets/images/product04.png'],
      price: 25,
      mainPrice: 40,
    ),
    ProductModel(
      name: 'Alpukat',
      weight: '1 Kg',
      cover: 'assets/images/product05.png',
      images: ['assets/images/product05.png'],
      price: 35,
      mainPrice: 50,
    ),
    ProductModel(
      name: 'Apel',
      weight: '1 Kg',
      cover: 'assets/images/product06.png',
      images: ['assets/images/product06.png'],
      price: 15,
      mainPrice: 20,
    ),
    ProductModel(
      name: 'Buah Naga',
      weight: '1 Kg',
      cover: 'assets/images/product07.png',
      images: ['assets/images/product07.png'],
      price: 20,
      mainPrice: 25,
    ),
    // SAYURR
    ProductModel(
      name: 'Kentang',
      weight: '1 Kg',
      cover: 'assets/images/kentang.png',
      images: ['assets/images/kentang.png'],
      price: 20,
      mainPrice: 25,
    ),
    ProductModel(
      name: 'Timun',
      weight: '1 Kg',
      cover: 'assets/images/timun.png',
      images: ['assets/images/timun.png'],
      price: 20,
      mainPrice: 25,
    ),
    ProductModel(
      name: 'Cabai',
      weight: '1 Kg',
      cover: 'assets/images/cabai.png',
      images: ['assets/images/cabai.png'],
      price: 13,
      mainPrice: 23,
    ),
    ProductModel(
      name: 'Bawang Putih',
      weight: '1 Kg',
      cover: 'assets/images/baput.png',
      images: ['assets/images/baput.png'],
      price: 17,
      mainPrice: 25,
    ),
    ProductModel(
      name: 'Bawang Merah',
      weight: '1 Kg',
      cover: 'assets/images/bamer.png',
      images: ['assets/images/bamer.png'],
      price: 10,
      mainPrice: 25,
    ),
    ProductModel(
      name: 'Kubis',
      weight: '1 Kg',
      cover: 'assets/images/kol.png',
      images: ['assets/images/kol.png'],
      price: 20,
      mainPrice: 25,
    ),
    ProductModel(
      name: 'Bayam',
      weight: '1 Kg',
      cover: 'assets/images/bayam.png',
      images: ['assets/images/bayam.png'],
      price: 5,
      mainPrice: 15,
    ),
    ProductModel(
      name: 'Wortel',
      weight: '1 Kg',
      cover: 'assets/images/wortel.png',
      images: ['assets/images/wortel.png'],
      price: 20,
      mainPrice: 25,
    ),

    // DAGING
    ProductModel(
      name: 'Daging Sapi',
      weight: '1 Kg',
      cover: 'assets/images/____.png',
      images: ['assets/images/___.png'],
      price: 120,
      mainPrice: 150,
    ),
    ProductModel(
      name: 'Daging Ayam',
      weight: '1 Kg',
      cover: 'assets/images/______.png',
      images: ['assets/images/_____.png'],
      price: 80,
      mainPrice: 100,
    ),
    ProductModel(
      name: 'Ikan Salmon',
      weight: '1 Kg',
      cover: 'assets/images/______.png',
      images: ['assets/images/____.png'],
      price: 70,
      mainPrice: 90,
    ),
    ProductModel(
      name: 'Daging Babi',
      weight: '500 gr',
      cover: 'assets/images/_____.png',
      images: ['assets/images/_____.png'],
      price: 60,
      mainPrice: 75,
    ),
    ProductModel(
      name: 'Daging Kambing',
      weight: '1 Kg',
      cover: 'assets/images/_____.png',
      images: ['assets/images/____.png'],
      price: 150,
      mainPrice: 180,
    ),
  ];

  /// List Of Dummy Bundles
  static List<BundleModel> bundles = [
    BundleModel(
      name: 'Paket 1',
      cover: 'assets/images/sayur01.png',
      items: [
        {
          'name': 'Bawang Merah',
          'image': 'assets/images/bamer.png',
          'quantity': '1 Kg'
        },
        {
          'name': 'Bawang Putih',
          'image': 'assets/images/baput.png',
          'quantity': '1 Kg'
        },
        {
          'name': 'Wortel',
          'image': 'assets/images/wortel.png',
          'quantity': '500 gr'
        },
        {
          'name': 'Bayam',
          'image': 'assets/images/bayam.png',
          'quantity': '1 ikat'
        },
        {
          'name': 'Cabai',
          'image': 'assets/images/cabai.png',
          'quantity': '300 gr'
        },
        {
          'name': 'Kentang',
          'image': 'assets/images/kentang.png',
          'quantity': '400 gr'
        },
        {
          'name': 'Kubis',
          'image': 'assets/images/kol.png',
          'quantity': '250 gr'
        },
        {
          'name': 'Timun',
          'image': 'assets/images/timun.png',
          'quantity': '200 gr'
        },
      ],
      price: 80,
      mainPrice: 100,
      weight: '3.65 Kg',
      size: 'Besar',
    ),
    BundleModel(
      name: 'Paket 2',
      cover: 'assets/images/sayur02.png',
      items: [
        {
          'name': 'Bawang Merah',
          'image': 'assets/images/bamer.png',
          'quantity': '500 rg'
        },
        {
          'name': 'Bawang Putih',
          'image': 'assets/images/baput.png',
          'quantity': '500 gr'
        },
        {
          'name': 'Wortel',
          'image': 'assets/images/wortel.png',
          'quantity': '100 gr'
        },
        {
          'name': 'Cabai',
          'image': 'assets/images/cabai.png',
          'quantity': '150 gr'
        },
        {
          'name': 'Kubis',
          'image': 'assets/images/kol.png',
          'quantity': '50 gr'
        },
      ],
      price: 70,
      mainPrice: 87,
      weight: '1,5 kg',
      size: 'Sedang',
    ),
    BundleModel(
      name: 'Paket 3',
      cover: 'assets/images/sayur03.png',
      items: [
        {
          'name': 'Bawang Merah',
          'image': 'assets/images/bamer.png',
          'quantity': '1 Kg'
        },
        {
          'name': 'Bawang Putih',
          'image': 'assets/images/baput.png',
          'quantity': '100 '
        },
        {
          'name': 'Bayam',
          'image': 'assets/images/bayam.png',
          'quantity': '1 ikat'
        },
        {
          'name': 'Wortel',
          'image': 'assets/images/wortel.png',
          'quantity': '150 gr'
        },
        {
          'name': 'Cabai',
          'image': 'assets/images/cabai.png',
          'quantity': '100 gr'
        },
      ],
      price: 50,
      mainPrice: 75,
      weight: '1.38 Kg',
      size: 'Kecil',
    ),
    BundleModel(
      name: 'Paket 4',
      cover: 'assets/images/sayur04.png',
      items: [
        {
          'name': 'Bawang Putih',
          'image': 'assets/images/baput.png',
          'quantity': '200 gr'
        },
        {
          'name': 'Wortel',
          'image': 'assets/images/wortel.png',
          'quantity': '200 gr'
        },
        {
          'name': 'Cabai',
          'image': 'assets/images/cabai.png',
          'quantity': '50 gr'
        },
        {
          'name': 'Kentang',
          'image': 'assets/images/kentang.png',
          'quantity': '130 gr'
        },
        {
          'name': 'Timun',
          'image': 'assets/images/timun.png',
          'quantity': '50 gr'
        },
      ],
      price: 35,
      mainPrice: 50,
      weight: '0,78 Kg',
      size: 'Kecil',
    ),
    // Tambahkan Pack 2, 3, 4 sesuai format di atas
  ];
}
