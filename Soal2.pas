program UAS_Soal2;
uses crt;

type
  TArray = array[1..100] of real;

var
  nilai: TArray;
  n, i, idxMax, idxMin: integer;
  total, rata, maks, min: real;
begin
  clrscr;
  write('Masukkan jumlah data N (1-100): '); readln(n);
  
  total := 0;
  for i := 1 to n do
  begin
    write('Masukkan nilai ke-', i, ': '); readln(nilai[i]);
    total := total + nilai[i];
  end;

  rata := total / n;
  maks := nilai[1]; idxMax := 1;
  min := nilai[1]; idxMin := 1;

  for i := 2 to n do
  begin
    if nilai[i] > maks then
    begin
      maks := nilai[i];
      idxMax := i;
    end;
    if nilai[i] < min then
    begin
      min := nilai[i];
      idxMin := i;
    end;
  end;

  writeln('--------------------------------------------------');
  writeln('jumlah mahasiswa yang terindikasi stres : ', total:0:2);
  writeln('rata-rata indeks stres                  : ', rata:0:2);
  writeln('Nilai Tertinggi (Max) : ', maks:0:2, ' pada indeks ke-', idxMax);
  writeln('Nilai Terendah (Min)  : ', min:0:2, ' pada indeks ke-', idxMin);
  readln;
end.
