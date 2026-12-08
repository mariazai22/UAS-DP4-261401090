//program Soal;
//uses crt;
//var
//  n, suku, countSuku, batasNilai, tengah: integer;
//  totalDeret: int64;
//  baris, spasi, bintang: integer;
//  menu,  b, i, temp, jmlDigit: integer;
//  a, hasilPangkat, faktorial: longint;
//  isPrima, valid: boolean;
//begin
//clrscr
//  repeat
//    clrscr
//    writeln('============================================================');
//   writeln('        menu          ');
//    writeln('============================================================');
//    writeln('1. kelipatan 3 dari 1 sampai N.');
//    writeln('2. Hitung Perpangkatan (A^B)');
//    writeln('7. Keluar Program');
//    writeln('------------------------------------------------------------');
//    readln(menu);
//case menu of
//1:
//begin
//  repeat
//    write('Masukkan bilangan ganjil N (3..11): ');
//    readln(n);
//   if (n < 3) or (n > 11) or (n mod 2 = 0) then
//      writeln('Error: N harus bilangan ganjil di rentang 3..11.');
// until (n >= 3) and (n <= 11) and (n mod 2 = 1);
//  suku := 3;
//  countSuku := 0;
//  totalDeret := 0;
//  batasNilai := n * 10;
//
//  write('Deret kelipatan-3 ganjil: ');
//  while (suku <= batasNilai) and (countSuku < n) do
//  begin
//    write(suku, ' ');
//    totalDeret := totalDeret + suku;
//    countSuku := countSuku + 1;
//    suku := suku + 6;
//end;
//writeln;
// writeln('Banyak suku deret: ', countSuku, ' | Total deret: ', totalDeret);
//  end;
//2:
//        begin
//          write('Masukkan basis A: ');
//          readln(a);
//          repeat
//            write('Masukkan eksponen B (>= 0): ');
//            readln(b);
//            valid := b >= 0;
//            if not valid then
//              writeln('  [Error] Eksponen B harus >= 0!');
//          until valid;
//          hasilPangkat := 1;
//          for i := 1 to b do
//            hasilPangkat := hasilPangkat * a;
//          writeln(a, '^', b, ' = ', hasilPangkat);
//          write('Tekan ENTER untuk kembali...');
//          readln;
//        end;
//3:
//        writeln('Program selesai. Sampai jumpa di UAS!');
//    else
//      writeln('Pilihan tidak valid! Silakan pilih 1 sampai 7.');
//      write('Tekan ENTER untuk melanjutkan...');
//      readln;
//    end;
//until menu = 3;
//end.




program Soal;
uses crt;
var
  n, suku, countSuku, batasNilai, tengah: integer;
  totalDeret: int64;
  baris, spasi, bintang: integer;
  
begin
clrscr;
  repeat
    write('Masukkan bilangan ganjil N (3..11): ');
    readln(n);
    if (n < 3) or (n > 11) or (n mod 2 = 0) then
      writeln('Error: N harus bilangan ganjil di rentang 3..11.');
  until (n >= 3) and (n <= 11) and (n mod 2 = 1);

  suku := 3;
  countSuku := 0;
  totalDeret := 0;
  batasNilai := n * 10;

  write('Deret kelipatan-3 ganjil: ');
  while (suku <= batasNilai) and (countSuku < n) do
  begin
    write(suku, ' ');
    totalDeret := totalDeret + suku;
    countSuku := countSuku + 1;
    suku := suku + 6;
  end;
  writeln;
  writeln('Banyak suku deret: ', countSuku, ' | Total deret: ', totalDeret);


end.
//program Soal;
//uses crt;
//var
//  n, suku, countSuku, batasNilai, tengah: integer;
//  totalDeret: int64;
//  baris, spasi, bintang: integer;
//  menu,  b, i, temp, jmlDigit: integer;
//  a, hasilPangkat, faktorial: longint;
//  isPrima, valid: boolean;
//begin
//clrscr
//  repeat
//    clrscr
//    writeln('============================================================');
//   writeln('        menu          ');
//    writeln('============================================================');
//    writeln('1. kelipatan 3 dari 1 sampai N.');
//    writeln('2. Hitung Perpangkatan (A^B)');
//    writeln('7. Keluar Program');
//    writeln('------------------------------------------------------------');
//    readln(menu);
//case menu of
//1:
//begin
//  repeat
//    write('Masukkan bilangan ganjil N (3..11): ');
//    readln(n);
//   if (n < 3) or (n > 11) or (n mod 2 = 0) then
//      writeln('Error: N harus bilangan ganjil di rentang 3..11.');
// until (n >= 3) and (n <= 11) and (n mod 2 = 1);
//  suku := 3;
//  countSuku := 0;
//  totalDeret := 0;
//  batasNilai := n * 10;
//
//  write('Deret kelipatan-3 ganjil: ');
//  while (suku <= batasNilai) and (countSuku < n) do
//  begin
//    write(suku, ' ');
//    totalDeret := totalDeret + suku;
//    countSuku := countSuku + 1;
//    suku := suku + 6;
//end;
//writeln;
// writeln('Banyak suku deret: ', countSuku, ' | Total deret: ', totalDeret);
//  end;
//2:
//        begin
//          write('Masukkan basis A: ');
//          readln(a);
//          repeat
//            write('Masukkan eksponen B (>= 0): ');
//            readln(b);
//            valid := b >= 0;
//            if not valid then
//              writeln('  [Error] Eksponen B harus >= 0!');
//          until valid;
//          hasilPangkat := 1;
//          for i := 1 to b do
//            hasilPangkat := hasilPangkat * a;
//          writeln(a, '^', b, ' = ', hasilPangkat);
//          write('Tekan ENTER untuk kembali...');
//          readln;
//        end;
//3:
//        writeln('Program selesai. Sampai jumpa di UAS!');
//    else
//      writeln('Pilihan tidak valid! Silakan pilih 1 sampai 7.');
//      write('Tekan ENTER untuk melanjutkan...');
//      readln;
//    end;
//until menu = 3;
//end.


