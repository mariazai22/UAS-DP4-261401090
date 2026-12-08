program CekTahunKabisat;
uses crt;

var
  bulan,tahun: longint;

begin
  clrscr;
  write('Masukkan tahun : ');
  readln(tahun);
  write('Masukan bulan : ');
  readln(bulan);

  writeln;
  if ((tahun mod 400 = 0) or ((tahun mod 4 = 0) and (tahun mod 100 <> 0))) then
    writeln(tahun, ' merupakan tahun kabisat,')
  else
    writeln(tahun,'dengan bulan ',bulan, ' bukan tahun kabisat.');

  readln;
end.