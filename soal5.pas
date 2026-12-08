program mathInteract;
uses crt;

var
opt : integer;
n : LongInt;
f : LongInt;
i : LongInt;
genanjil : string;
temp : integer;
avg : real;
nilai1, nilai2, nilai3 : integer;

function Faktorial(n : integer) : longint;
var
  i : integer;
  f : longint;
begin
  f := 1;
  for i := 1 to n do
    f := f * i;
  Faktorial := f;
end;


begin
    repeat
        clrscr;
        writeln('Main Menu');
        writeln('(1) Hitung Faktorial N!');
        writeln('(2) Cek Bilangan Ganjil/Genap');
        writeln('(3) Hitung Rata-Rata 3 Nilai');
        writeln('(4) Keluar');
        write('> ');readln(opt);

        case opt of
        1 :
        begin
            write('Masukkan N: ');readln(n);
            writeln('Hasil faktorial dari ', n, ' adalah ', Faktorial(n));
            writeln('Tekan Enter untuk kembali ke main menu.');
            readln();
        end;
        2 : 
        begin
            write('Masukkan bilangan: ');readln(n);
            if (n mod 2 = 0) then
                begin
                genanjil := 'genap'
                end
            else
            begin
                genanjil := 'ganjil'
            end;
            writeln('Bilangan ', n, ' adalah bilangan ', genanjil, '.');
            writeln('Tekan Enter untuk kembali ke main menu.');
            readln();
        end;
        3 :
        begin
            write('Masukkan Nilai 1: ');readln(nilai1);
            write('Masukkan Nilai 2: ');readln(nilai2);
            write('Masukkan Nilai 3: ');readln(nilai3);
            avg := (nilai1 + nilai2 + nilai3) / 3;
            writeln('Rata-rata dari tiga bilangan tersebut adalah', avg:3:0, '.');
            writeln('Tekan Enter untuk kembali ke main menu.');
            readln();
        end;
        4 : writeln('Selamat tinggal.');
        else
        writeln('Pilihan tidak valid');
        writeln('Tekan Enter untuk kembali ke main menu.');
        readln();
        end;       


    until opt = 4;
    readln();
end.