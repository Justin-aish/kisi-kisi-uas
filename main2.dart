import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main() {
  List<Produk> katalog = [];
  int nomor = 1;

  while (true) {
    print('\n--Supermarket Apa Adanya--');
    print('1. Tambah Produk');
    print('2. Lihat Produk');
    print('3. Hapus Produk');
    stdout.write('Pilih menu (1/2/3): ');
    String? pilihan = stdin.readLineSync();

    if (pilihan == '1') {
      // --- MENU 1: TAMBAH PRODUK ---
      print('\n--Pilih Jenis Produk--');
      print('1. Produk Susu Steril');
      print('2. Produk Susu UHT');
      stdout.write('Pilihan jenis produk (1/2): ');
      String? jenis = stdin.readLineSync();

      if (jenis == '1') {
        stdout.write('Nama Produk: ');
        String nama = stdin.readLineSync() ?? '';

        stdout.write('Harga Produk: ');
        double harga = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;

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
        int persenDiskon = 0;

        if (adaDiskon == 'ya') {
          stdout.write('Masukkan persentase diskon (tanpa %): ');
          persenDiskon = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
        }

        // Membuat objek Produksususteril
        var susuSteril = Produksususteril(
          id: nomor,
          nama: nama,
          harga: harga,
          kemasan: kemasan,
        );

        // Hitung dan simpan harga diskon jika persen > 0
        if (persenDiskon > 0) {
          double hasilDiskon = susuSteril.hargaDiskon(persenDiskon, harga);
          susuSteril.sethargadiskon = hasilDiskon;
        } 

        katalog.add(susuSteril);
        nomor++;
        print('Produk berhasil ditambahkan');

      } else if (jenis == '2') {
        stdout.write('Nama Produk: ');
        String nama = stdin.readLineSync() ?? '';

        stdout.write('Harga Produk: ');
        double harga = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;

        stdout.write('Rasa Produk: ');
        String rasa = stdin.readLineSync() ?? '';

        // Membuat objek Produksusuuht
        var susuUht = Produksusuuht(
          id: nomor,
          nama: nama,
          harga: harga,
          rasa: rasa,
        );

        katalog.add(susuUht);
        nomor++;
        print('Produk berhasil ditambahkan');

      } else {
        print('Pilihan jenis produk tidak valid.');
      }

    } else if (pilihan == '2') {
      // --- MENU 2: LIHAT PRODUK ---
      lihatProduk(katalog);

    } else if (pilihan == '3') {
      // --- MENU 3: HAPUS PRODUK ---
      lihatProduk(katalog);

      if (katalog.isNotEmpty) {
        stdout.write('\nMasukkan ID produk yang ingin dihapus: ');
        int? idHapus = int.tryParse(stdin.readLineSync() ?? '');

        int indexDitemukan = -1;
        for (int i = 0; i < katalog.length; i++) {
          if (katalog[i].getid == idHapus) {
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
    } else {
      print('Menu tidak tersedia, silakan pilih 1, 2, atau 3.');
    }
  }
}

// Fungsi bantuan untuk menampilkan daftar produk (digunakan di Menu 2 & Menu 3)
void lihatProduk(List<Produk> katalog) {
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  print('\n--Daftar Produk Katalog--');
  int no = 1;
  for (var element in katalog) {
    if (element is Produksususteril) {
      String infoDiskon = element.gethargadiskon > 0
          ? '${element.gethargadiskon}'
          : 'Tidak ada Diskon';
      print(
          '$no. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | $infoDiskon');
    } else if (element is Produksusuuht) {
      print(
          '$no. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}');
    }
    no++;
  }
}