var n: integer;
begin
  write('Порядок квадратної матриці (1..100): ');
  readln(n);
  if (n < 1) or (n > 100) then
  begin
    writeln('Некоректний розмір.');
    exit;
  end;
  var a := new integer[n, n];
  var sum: int64 := 0;
  for var i := 0 to n - 1 do
    for var j := 0 to n - 1 do
      a[i, j] := Random(201) - 100;
  for var i := 0 to n - 1 do
    sum += a[i, i];
  writeln('Середнє арифметичне: ', sum / n:0:2);
end.
