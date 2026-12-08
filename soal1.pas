program keluarsatunol;
uses crt;

var
    n : integer;
    i : integer;
    j : integer;
    out : integer;
    valid : boolean;
begin
    repeat
        write('N = ');readln(n);
        if (n >= 1) and (n <= 20) then
        begin
            valid := true;
        end
        else
        begin
            clrscr;
            writeln('N harus diantara 1-20. Coba lagi.');
            valid := false;
        end;
    until valid;

    for i := 1 to n do
    begin
        for j := 1 to i do
        begin
            if (j mod 2 = 0) then
            begin
                write('0 ');
            end
            else if (j mod 2 = 1) then
            begin
                write('1 ');
            end
        end;
        writeln();
    end;
end.