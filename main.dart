import 'produk.dart';
import 'produksususteril.dart';

void main(){
  //tambah produk
  // Cara 1 lewat constractor
  List<Produk> katalog = [];

  var produkbaru = Produksususteril(
  harga: 10000, 
  id: 1, 
  kemasan: 'Kaca', 
  nama: 'Susu Beruang',
  );
}