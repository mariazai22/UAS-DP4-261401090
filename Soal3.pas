program Pola_KotakPenuh;
uses crt;
var
  n, i, j: integer;
begin
  clrscr;
  write('Masukkan ukuran sisi N: '); readln(n);
  for i := 1 to n do
  begin
    for j := 1 to n do write('#');
    writeln;
  end;
  readln;
end.