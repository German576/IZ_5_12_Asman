program OrthonormalMatrix;

const
  EPS = 1e-9;

var
  M, i, j, k: integer;
  A: array[1..10, 1..10] of real;
  sum: real;
  ok: boolean;

begin
  readln(M);
  for i := 1 to M do
    for j := 1 to M do
      read(A[i, j]);

  ok := true;

  for i := 1 to M do
  begin
    sum := 0.0;
    for k := 1 to M do
      sum := sum + A[i, k] * A[i, k];
    if abs(sum - 1.0) >= EPS then
      ok := false;
  end;

  if ok then
    for i := 1 to M - 1 do
      for j := i + 1 to M do
      begin
        sum := 0.0;
        for k := 1 to M do
          sum := sum + A[i, k] * A[j, k];
        if abs(sum) >= EPS then
          ok := false;
      end;

  if ok then
    writeln('YES')
  else
    writeln('NO');
end.
