import 'dart:io';

void main(){
  stdout.write("Masukkan angka: ");
  String? input = stdin.readLineSync();

  int angka = int.tryParse(input ?? "") ?? 0;

  if (angka <= 1){
    print("Bukan bilangan prima");
    return;
  }

  bool Prima = true;

  for (int i = 2; i <= angka ~/ 2; i++){
    if (angka % 2 == 0){
      Prima = false;
      break;
    }
  }

  if (Prima){
    print("$angka adalah bilangan prima!");
  } else{
      print("$angka bukan bilangan prima");
    }
}