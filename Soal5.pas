program soal5;
uses crt;

var
    berat, tinggi, bmi, suhu, minum : real;
    menu : integer;

begin
    clrscr;

    repeat
        clrscr;
        writeln('PILIHAN MENU');
        writeln('1. Hitung Indeks Massa Tubuh / BMI');
        writeln('2. Cek Kategori Suhu Tubuh');
        writeln('3. Hitung Kebutuhan Air Minum Harian');
        writeln('4. Keluar');
        write('Pilih Menu (1-4) : ');
        readln(menu);

        case menu of
            1 :
            begin
                clrscr;
                writeln('HITUNG INDEKS MASSA TUBUH');
                write('Masukkan Berat Badan (kg) : ');
                readln(berat);
                write('Masukkan Tinggi Badan (m) : ');
                readln(tinggi);

                bmi := berat / (tinggi * tinggi);
                writeln;
                writeln('Indeks massa tubuh Anda : ', bmi:0:2);
                readln;
            end;
            2 :
            begin
                clrscr;
                writeln('CEK KATEGORI SUHU TUBUH');
                write('Masukkan Suhu Tubuh : ');
                readln(suhu);

                if suhu < 37.5 then
                    writeln('Suhu tubuh anda normal')
                else 
                    writeln('Anda terkategori demam');
                readln;
            end;

            3 :
            begin
                clrscr;
                writeln('HITUNG KEBUTUHAN AIR MINUM HARIAN');
                write('Masukkan berat badan (kg) : ');
                readln(berat);

                minum := berat * 30;
                writeln('Kebutuhan air minum harian anda adalah : ', minum:0:2, ' ml');
                readln;
            end;

            4 :
            begin
                clrscr;
                writeln('KELUAR');
                writeln('Terima Kasih');
            end;
        end;

    until menu = 4;
end.


                    
