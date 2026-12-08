program UAS_Kritis1_ERapor;
uses crt;

const
  MAX = 50;

type
  TMahasiswa = record
    nim: string[10];
    nama: string[25];
    tugas, uts, uas: real;
    na: real;
    grade: char;
  end;

  TArrayMhs = array[1..MAX] of TMahasiswa;

procedure InputDataMahasiswa(var data: TArrayMhs; var n: integer);
var
  i: integer;
begin
  repeat
    write('Masukkan jumlah mahasiswa (1 - 50): '); readln(n);
    if (n < 1) or (n > MAX) then
      writeln('Error: Jumlah mahasiswa harus antara 1 sampai 50!');
  until (n >= 1) and (n <= MAX);

  writeln('--------------------------------------------------');
  for i := 1 to n do
  begin
    writeln('Data Mahasiswa ke-', i);
    write('  NIM   : '); readln(data[i].nim);
    write('  Nama  : '); readln(data[i].nama);
    
    repeat
      write(' keaktifan (0-100): '); readln(data[i].tugas);
      write('  UTS   (0-100): '); readln(data[i].uts);
      write('  UAS   (0-100): '); readln(data[i].uas);
      if (data[i].tugas < 0) or (data[i].tugas > 100) or
         (data[i].uts < 0) or (data[i].uts > 100) or
         (data[i].uas < 0) or (data[i].uas > 100) then
        writeln('Peringatan: Nilai komponen wajib berada di rentang 0 - 100!');
    until (data[i].tugas >= 0) and (data[i].tugas <= 100) and
          (data[i].uts >= 0) and (data[i].uts <= 100) and
          (data[i].uas >= 0) and (data[i].uas <= 100);
    writeln('--------------------------------------------------');
  end;
end;


function HitungNA(tugas, uts, uas: real): real;
begin
  HitungNA := (0.25 * tugas) + (0.35 * uts) + (0.40 * uas);
end;

function KonversiGrade(na: real): char;
begin
  if na >= 85 then KonversiGrade := 'A'
  else if na >= 75 then KonversiGrade := 'B'
  else if na >= 70 then KonversiGrade := 'C' 
  else if na >= 60 then KonversiGrade := 'D'
  else KonversiGrade := 'E';
end;


procedure TampilkanLaporan(data: TArrayMhs; n: integer);
var
  i, idxMax: integer;
  totalKelas, rataKelas, maxNA: real;
begin
  clrscr;
  totalKelas := 0;
  maxNA := -1;
  idxMax := 1;

  writeln('==================================================================');
  writeln('                 REKAPITULASI NILAI AKHIR KELAS                   ');
  writeln('==================================================================');
  writeln('No  NIM       Nama Mahasiswa         Tugas  UTS   UAS   NA   Grade');
  writeln('------------------------------------------------------------------');

  for i := 1 to n do
  begin
    data[i].na := HitungNA(data[i].tugas, data[i].uts, data[i].uas);
    data[i].grade := KonversiGrade(data[i].na);
    totalKelas := totalKelas + data[i].na;

    if data[i].na > maxNA then
    begin
      maxNA := data[i].na;
      idxMax := i;
    end;

    writeln(i:2, '  ', data[i].nim:-9, ' ', data[i].nama:-22, 
            data[i].tugas:5:0, ' ', data[i].uts:5:0, ' ', data[i].uas:5:0, 
            ' ', data[i].na:5:2, '   ', data[i].grade);
  end;

  rataKelas := totalKelas / n;
  writeln('==================================================================');
  writeln('Rata-rata Kelas     : ', rataKelas:0:2);
  writeln('Mahasiswa Tertinggi : ', data[idxMax].nama, ' (NIM: ', data[idxMax].nim, ') dengan NA = ', maxNA:0:2);
  writeln('==================================================================');
end;


var
  mhs: TArrayMhs;
  jml: integer;
begin
  clrscr;
  InputDataMahasiswa(mhs, jml);
  TampilkanLaporan(mhs, jml);
  writeln('Tekan ENTER untuk keluar...');
  readln;
end.
