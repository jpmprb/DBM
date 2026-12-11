@echo off
setlocal
chcp 65001 >nul
rem Abre no Renew 5.0 todas as redes .rnw desta pasta.
rem No Windows, basta fazer duplo clique neste ficheiro no Explorador de Ficheiros.
rem
rem O script procura a raiz do repositório (a pasta que contém as pastas
rem scripts e renew5.0), subindo a partir desta pasta, e chama o script
rem scripts\renew-ext-powershell.ps1 a partir desta pasta. Esse script abre o
rem Renew com as redes .rnw da pasta e põe no classpath do simulador a pasta
rem e os ficheiros .jar que ela contém.

cd /d "%~dp0"
set "RAIZ=%~dp0"

:procurar
if exist "%RAIZ%scripts\renew-ext-powershell.ps1" if exist "%RAIZ%renew5.0\de.renew.loader.jar" goto encontrada
for %%I in ("%RAIZ%.") do set "PAI=%%~dpI"
if /i "%PAI%"=="%RAIZ%" goto erro
set "RAIZ=%PAI%"
goto procurar

:encontrada
powershell -NoProfile -ExecutionPolicy Bypass -File "%RAIZ%scripts\renew-ext-powershell.ps1"
if errorlevel 1 goto falhou
endlocal
exit /b 0

:falhou
echo.
echo O Renew terminou com erro. Veja as mensagens acima.
pause
endlocal
exit /b 1

:erro
echo Não foram encontradas as pastas scripts e renew5.0 do repositório.
pause
endlocal
exit /b 1
