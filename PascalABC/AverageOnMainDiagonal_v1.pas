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
  writeln('Введіть елементи матриці рядками:');
  for var i := 0 to n - 1 do
    for var j := 0 to n - 1 do
      read(a[i, j]);
  for var i := 0 to n - 1 do
    sum += a[i, i];
  writeln('Середнє арифметичне: ', sum / n:0:2);
end.
