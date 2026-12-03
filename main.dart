import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main(){
  List<Produk> katalog = [];
  //Tambah produk
  // // Cara 1 lewat constractor
  // var produkbaru = Produksususteril(
  // harga: 10000.0 (Ada .0 karena tipe data double), 
  // id: 1, 
  // kemasan: 'Kaca', 
  // nama: 'Susu Beruang',
  // );

  //Cara 1 buat susu uht
  var produkbaru2 = Produksusuuht(
    id: 2,
    nama: 'Susu Diamond',
    harga: 12000.0,
    rasa: 'Cokelat',

     );

  //Cara kedua setter getter karena private atributnya
  var produkbaru = Produksususteril();
  produkbaru.setid = 1;
  produkbaru.setnama = 'Susu Beruang';
  produkbaru.setharga = 10000.0;
  produkbaru.setkemasan = 'Kaca';

  katalog.add(produkbaru);
  katalog.add(produkbaru2);

  print(katalog.length); //cek jumlah data
  katalog.add(produkbaru2);

  //Lihat Produk
  for (var element in katalog) {
    if (element is Produksususteril) {
      print('${element.getnama} | ${element.getkemasan}');
    }
    if (element is Produksusuuht) {
      print('${element.getnama} | ${element.getrasa}');
    }
  }
  //Hapus Produk
}