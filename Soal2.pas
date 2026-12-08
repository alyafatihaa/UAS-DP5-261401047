program soal2;
uses crt;

var
    rerata, total, tertinggi: real;
    suhu : array[1..50] of real;
    n, i, demam : integer;

begin
    clrscr;
    repeat
    write('Masukkan Jumlah Pasien (maks 50) : ');
    readln(n);
    until (n >= 1) and (n <= 5);

    for i:= 1 to n do
    begin
        repeat
            write('Suhu tubuh pasien ke-', i, ' : ');
            readln(suhu[i]);
        until (suhu[i] >= 0) and (suhu[i] <= 50);

        total := total + suhu[i];
    end;

    tertinggi := suhu[1];

    for i:= 1 to n do
    begin
        if suhu[i] > tertinggi then
            tertinggi := suhu[i];
    end;

    rerata := total / n;

    demam := 0;
    for i:= 1 to n do
    begin
        if suhu[i] >= 37.5 then
            demam := demam + 1;
    end;

    writeln('Rata-rata suhu pasien : ', rerata:0:2);
    writeln('Suhu tertinggi : ', tertinggi:0:2);
    writeln('Jumlah pasien terindikasi demam : ', demam);
end.
    

