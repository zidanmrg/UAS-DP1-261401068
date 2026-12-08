// PROGRAM DNF.


program nilaiAkhir;
uses crt;

var
tugas, uas: real;
nama: string;
nilai: real;
status: string;
hasil : real;


function HasilNilaiAkhir(tugas, uas: real): real;
begin
    HasilNilaiAkhir := (tugas * 0.4) + (uas * 0.6);
end;

procedure CekKelulusan(nama: string; nilai: real);
begin
    write('Masukkan Nama: ');readln(nama);
    nilai := hasil;
    if nilai >= 65 then
    begin
        status := 'LULUS';
    end;
    else
    begin
        status := 'TIDAK LULUS';
    end;

end;


begin
    write('Masukkan nilai tugas: ');readln(tugas);
    write('Masukkan nilai UAS: ');readln(uas);
    CekKelulusan;


end.