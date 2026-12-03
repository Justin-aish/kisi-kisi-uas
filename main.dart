// import 'produk.dart';
// import 'produksususteril.dart';
// import 'produksusuuht.dart';

// void main() {
//   //tambah produk
//   List<Produk> katalog = [];
// //cara 1 lewat constructor
//   // var produkbaru = Produksususteril(harga: 10000.0, id: 1, kemasan: 'Kaca', nama: 'Susu Beruang');
// //cara2 lewat setter getter karena private atrbutnya
//   var produkbaru = Produksususteril();
//   produkbaru.setid = 1;
//   produkbaru.setnama = 'susu beruang';
//   produkbaru.setharga = 10000.0;
//   produkbaru.setkemasan = 'Kaca';

//   var produkbaru2 = Produksusuuht(
//       id: 2, nama: 'susu diamond', harga: 12000.0, rasa: 'Cokelat');

//   katalog.add(produkbaru);
//   katalog.add(produkbaru2);
// //cek jumlah data
//   print(katalog.length);
//   //lihat produk
//   for (var element in katalog) {
//     if (element is Produksususteril) {
//       print('${element.getnama} | ${element.getkemasan}');
//     }
//     if (element is Produksusuuht) {
//       print('${element.getnama} | ${element.getrasa}');
//     }

//   }
//   //hapus produk
// }
import 'dart:async';
import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main() {
  List<Produk> katalog = [];
  int nomor = 1;

  while (true) {
    print('\n ---supermarket hihu---');
    print('1. Tambah produk');
    print('2. Lihat produk');
    print('3. Hapus Produk');
    stdout.write('Masukkan pilihan menu yang diinginkan (1/2/3):');
    String? pilihan = stdin.readLineSync();

    if (pilihan == '1') {
      print('\n ---Pilih Jenis Produk---');
      print('1. Produk Susu steril');
      print('2. Produk Susu UHT');
      stdout.write('Pilih jenis produk yang diinginkan (1/2):');
      String? jenis = stdin.readLineSync();

      if (jenis == '1') {
        stdout.write('Nama Produk');
        String nama = stdin.readLineSync() ?? '';

        stdout.write('Harga Produk:');
        double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

        print('\n pilih jenis kemasan');
        print('1. Kaca');
        print('2. Kaleng');
        stdout.write('Pilih jenis kemasan (1/2):');
        String? pilih = stdin.readLineSync();
        String kemasan = '';
        if (pilih == '1') {
          kemasan = 'Kaca';
        }
        if (pilih == '2') {
          kemasan = 'Kaleng';
        }

        stdout.write('Apakah produk ini memilki diskon?(ya/tidak)');
        String? diskon = stdin.readLineSync()?.toLowerCase();
        int persen = 0;

        if (diskon == 'ya') {
          stdout.write('Berapa persen diskon produk ini?');
          persen = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
        }

        var sususteril = Produksususteril(
            id: nomor, nama: nama, harga: harga, kemasan: kemasan);

        //rumus diskon
        if (persen > 0) {
          double hasildiskon = sususteril.hargaDiskon(persen, harga);
          sususteril.sethargadiskon = hasildiskon;
        }
        katalog.add(sususteril);
        nomor++;
        print('Produk berhasil ditambahkan');
      } else if (jenis == '2') {
        stdout.write('Nama Produk:');
        String nama = stdin.readLineSync() ?? '';

        stdout.write('Harga Produk:');
        double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

        stdout.write('Rasa Produk:');
        String rasa = stdin.readLineSync() ?? '';

        var susuuht = Produksusuuht(id: nomor, harga: harga, rasa: rasa);

        katalog.add(susuuht);
        nomor++;
        print('Produk berhasil ditambahkan');
      } else {
        print('Pilihan jenis produk tidak valid');
      }
    }
  }

  //tambah produk
}
