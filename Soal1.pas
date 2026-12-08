program soal1;
uses crt;

var
    n, i, j : integer;

begin
    clrscr;
    repeat
        write('Masukkan Ukuran persegi : ');
        readln(n);
    until (n >= 3) and (n mod 2 = 1);

    for i:= 1 to n do
    begin
        for j:= 1 to n do
        if i = j then
        write()


end.
    