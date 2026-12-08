program soal4;
uses crt;

type
    TPasien = record
    IDPasien, Nama : string;
    BiayaKonsultasi, BiayaObat, TotalBayar : longint;
end;

var
    pasien : array [1..30] of TPasien;
    n, i : integer;

begin
    clrscr;
    repeat
    write('Masukkan Jumlah Pasien (maks 30): ');
    readln(n);
    until (n>= 1) and (n<= 30);

    for i := 1 to n do
    begin
        writeln;
        writeln('Pasien ke-', i);

        write('Nama : ');
        readln(pasien[i].Nama);

        write('ID Pasien : ');
        readln(pasien[i].IDPasien);

        write('Biaya konsultasi : ');
        readln(pasien[i].BiayaKonsultasi);

        write('Biaya obat : ');
        readln(pasien[i].BiayaObat);

        pasien[i].TotalBayar := pasien[i].BiayaKonsultasi + pasien[i].BiayaObat;

    end;

    writeln;
    writeln('== REKAPITULASI PASIEN ==');

    for i:= 1 to n do
    begin
        writeln('ID Pasien : ', pasien[i].IDPasien);
        writeln('Nama Pasien : ', pasien[i].Nama);
        writeln('Biaya Konsultasi : ', pasien[i].BiayaKonsultasi);
        writeln('Biaya Obat : ', pasien[i].BiayaObat);
        writeln('Total yang harus dibayar : ', pasien[i].TotalBayar);
        writeln;
    end;

end.
