function MainDiagonalMean(a: array[,] of integer): real;
begin
  var count := a.GetLength(0);
  var sum: int64 := 0;
  for var i := 0 to count - 1 do
    sum += a[i, i];
  Result := sum / count;
end;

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
  for var i := 0 to n - 1 do
    for var j := 0 to n - 1 do
      a[i, j] := Random(201) - 100;
  writeln('Згенерована матриця:');
  for var i := 0 to n - 1 do
  begin
    for var j := 0 to n - 1 do
      write(a[i, j]:5);
    writeln;
  end;
  writeln('Середнє арифметичне: ', MainDiagonalMean(a):0:2);
end.
