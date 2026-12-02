@echo off
setlocal
cd /d "%~dp0"
echo ============================================================
echo  Compile Tesis (XeLaTeX - Biber - XeLaTeX - XeLaTeX)
echo  Tutup dulu Tesis.pdf di Edge/Acrobat sebelum menjalankan.
echo  Jangan menyimpan file atau menekan Build di VS Code
echo  sampai proses ini selesai.
echo ============================================================
echo.
echo [0/4] Menghapus file bantu lama...
del /q Tesis.aux Tesis.bbl Tesis.bcf Tesis.blg Tesis.toc Tesis.lof Tesis.lot Tesis.loa Tesis.lol Tesis.out Tesis.run.xml Tesis.equ Tesis.xdv Tesis.synctex.gz "Tesis.synctex(busy)" 2>nul

echo [1/4] XeLaTeX tahap 1 (tanpa PDF)...
xelatex -no-pdf -interaction=nonstopmode -file-line-error Tesis.tex >nul
if errorlevel 1 goto gagal

echo [2/4] Biber (daftar pustaka)...
biber Tesis >biber-output.txt
if errorlevel 1 goto gagalbiber

echo [3/4] XeLaTeX tahap 2 (tanpa PDF)...
xelatex -no-pdf -interaction=nonstopmode -file-line-error Tesis.tex >nul
if errorlevel 1 goto gagal

echo [4/4] XeLaTeX tahap 3 (membuat Tesis.pdf, sekitar 1-2 menit)...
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
