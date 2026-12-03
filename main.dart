import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

// Struktur Data Utama (Polymorphism & Auto-increment ID)
List<Produk> katalog = [];
int nomor = 1;

void main() {
  bool jalan = true;

  while (jalan) {
    tampilmenu();
    stdout.write('Pilih menu (1/2/3): ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahproduk();
        break;
      case '2':
        lihatproduk();
        break;
      case '3':
        hapusproduk();
        break;
      default:
        print('Pilihan tidak valid, silakan pilih 1, 2, atau 3.');
    }
    print(''); // Baris kosong pemisah antar iterasi
  }
}

// Fungsi Menampilkan Menu Utama
void tampilmenu() {
  print('--Supermarket Apa Adanya--');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
}

// Fungsi Menu 1: Tambah Produk
void tambahproduk() {
  print('\n--- Tambah Produk ---');
  print('1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  stdout.write('Pilih jenis produk (1/2): ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    // Opsi 1: Susu Steril
    stdout.write('Masukkan Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Masukkan Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

    print('Pilih Kemasan (1. Kaca / 2. Kaleng): ');
    stdout.write('Pilihan kemasan: ');
    String? pilihKemasan = stdin.readLineSync();
    String kemasan = '';
    if (pilihKemasan == '1') {
      kemasan = 'Kaca';
    } else if (pilihKemasan == '2') {
      kemasan = 'Kaleng';
    }

    stdout.write('Apakah ada diskon? (ya/tidak): ');
    String? adaDiskon = stdin.readLineSync()?.toLowerCase();

    int persen = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Masukkan persentase diskon (tanpa %): ');
      persen = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    }

    // Buat objek Produksususteril
    Produksususteril susuSteril = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    // Hitung dan set harga diskon jika persen > 0 menggunakan mixin Diskon
    if (persen > 0) {
      double hasilDiskon = susuSteril.hargaDiskon(persen, harga);
      susuSteril.sethargadiskon = hasilDiskon;
    }

    katalog.add(susuSteril);
    nomor++;
    print('Produk berhasil ditambahkan');
  } else if (jenis == '2') {
    // Opsi 2: Susu UHT
    stdout.write('Masukkan Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Masukkan Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

    stdout.write('Masukkan Rasa Produk: ');
    String rasa = stdin.readLineSync() ?? '';

    // Buat objek Produksusuuht
    Produksusuuht susuUht = Produksusuuht(
      id: nomor,
      nama: nama,
      harga: harga,
      rasa: rasa,
    );

    katalog.add(susuUht);
    nomor++;
    print('Produk berhasil ditambahkan');
  } else {
    print('Jenis produk tidak valid.');
  }
}

// Fungsi Menu 2: Lihat Produk
void lihatproduk() {
  print('\n--- Daftar Katalog Produk ---');
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  int noUrut = 1;
  for (var element in katalog) {
    if (element is Produksususteril) {
      var diskon = element.gethargadiskon ?? 0;
      String infoDiskon = (diskon > 0) ? '$diskon' : 'Tidak ada Diskon';
      print(
        '$noUrut. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | $infoDiskon',
      );
    } else if (element is Produksusuuht) {
      print(
        '$noUrut. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}',
      );
    }
    noUrut++;
  }
}

// Fungsi Menu 3: Hapus Produk
void hapusproduk() {
  lihatproduk();

  if (katalog.isEmpty) {
    return;
  }

  stdout.write('\nMasukkan ID produk yang ingin dihapus: ');
  int? targetId = int.tryParse(stdin.readLineSync() ?? '');

  // Cari indeks berdasarkan kecocokan getid
  int indexDitemukan = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == targetId) {
      indexDitemukan = i;
      break;
    }
  }

  if (indexDitemukan == -1) {
    print('Produk tidak ada dalam list');
  } else {
    String namaProduk = katalog[indexDitemukan].getnama;
    stdout.write('Apakah Anda yakin hapus produk $namaProduk? (ya/tidak): ');
    String? konfirmasi = stdin.readLineSync()?.toLowerCase();

    if (konfirmasi == 'ya') {
      katalog.removeAt(indexDitemukan);
      print('Produk berhasil dihapus');
    } else {
      print('Produk tidak jadi dihapus');
    }
  }
}