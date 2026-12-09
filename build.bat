@echo off
setlocal
cd /d "%~dp0"
echo ============================================================
echo  Compile Tesis (XeLaTeX - Biber - XeLaTeX x3)
echo  Tutup dulu Tesis.pdf di Edge/Acrobat sebelum menjalankan.
echo  Jangan menyimpan file atau menekan Build di VS Code
echo  sampai proses ini selesai.
echo ============================================================
echo Folder : %CD%
findstr /c:"a4paper,oneside]" Tesis.tex >nul
if errorlevel 1 (echo Mode   : BOLAK-BALIK - twoside) else (echo Mode   : SATU SISI - oneside)
echo.
echo [0/5] Menghapus file bantu lama...
del /q Tesis.aux Tesis.bbl Tesis.bcf Tesis.blg Tesis.toc Tesis.lof Tesis.lot Tesis.loa Tesis.lol Tesis.out Tesis.run.xml Tesis.equ Tesis.xdv Tesis.synctex.gz "Tesis.synctex(busy)" 2>nul

echo [1/5] XeLaTeX tahap 1 (tanpa PDF)...
xelatex -no-pdf -interaction=nonstopmode -file-line-error Tesis.tex >nul
if errorlevel 1 goto gagal

echo [2/5] Biber (daftar pustaka)...
biber Tesis >biber-output.txt
if errorlevel 1 goto gagalbiber

echo [3/5] XeLaTeX tahap 2 (tanpa PDF)...
xelatex -no-pdf -interaction=nonstopmode -file-line-error Tesis.tex >nul
if errorlevel 1 goto gagal

echo [4/5] XeLaTeX tahap 3 (tanpa PDF, menyesuaikan nomor halaman Daftar Isi)...
xelatex -no-pdf -interaction=nonstopmode -file-line-error Tesis.tex >nul
if errorlevel 1 goto gagal

echo [5/5] XeLaTeX tahap 4 (membuat Tesis.pdf, sekitar 1-2 menit)...
xelatex -synctex=1 -interaction=nonstopmode -file-line-error Tesis.tex >nul
if errorlevel 1 goto gagal

echo.
echo SELESAI.
findstr /c:"Output written" Tesis.log
goto akhir

:gagal
echo.
echo GAGAL. Baris error dari Tesis.log:
findstr /n /r /c:"^!" /c:"^\./.*:[0-9][0-9]*:" Tesis.log
findstr /c:"Unable to open" /c:"Permission denied" Tesis.log
goto akhir

:gagalbiber
echo.
echo GAGAL di Biber. Pesan error:
findstr /c:"ERROR" biber-output.txt
goto akhir

:akhir
echo.
pause
