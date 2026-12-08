program soal3;
uses crt;

function HitungTotalBiaya(konsultasi, obat : longint): longint;
begin
    HitungTotalBiaya := konsultasi + obat;
end;

procedure CetakTagihan(nama : string; total : longint; isBPJS : char);
begin
    if isBPJS = ('Y') or ('y') then
        total := 0;

    writeln('Nama : ', nama);
    writeln('Total biaya : ', total);
end;

var
    nama : string;
    konsultasi, obat : integer;
begin
    clrscr;
    write('Masukkan Nama : ');
    readln(nama);
    write('Masukkan Biaya Konsultasi : ');
    readln(konsultasi);
    write('Masukkan Biaya Obat : ');
    readln(obat);
    HitungTotalBiaya(konsultasi, obat);
    CetakTagihan;
end.