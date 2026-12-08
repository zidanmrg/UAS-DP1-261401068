program nilaiUjian;
uses crt;

var
valid : boolean;
n : integer;
i : integer;
j : integer;
nilai : array[1..50] of integer;
temp : integer;
sum : integer;
avg : real;

begin
    sum := 0;
    repeat
        write('N = ');readln(n);
        if (n >= 1) and (n <= 50) then
        begin
            valid := true;
        end
        else
        begin
            clrscr;
            writeln('N harus diantara 1-50. Coba lagi.');
            valid := false;
        end;
    until valid;

    for i := 1 to n do
    begin
        write('Masukkan nilai mahasiswa ke-', i, ': ');
        readln(nilai[i]);
    end;

    for i := 1 to n - 1 do
        for j := 1 to n - i do
            if nilai[j] > nilai[j+1] then
                begin
                    temp := nilai[j];
                    nilai[j] := nilai[j+1];
                    nilai[j+1] := temp;
                end;

    for i := 1 to n do
        sum := sum + nilai[i];

    avg := sum / n;
        
    writeln('Nilai Rata-rata: ', avg:3:0);
    writeln('Nilai tertinggi: ', nilai[n]);
    writeln('Nilai terendah: ', nilai[1]);


end.