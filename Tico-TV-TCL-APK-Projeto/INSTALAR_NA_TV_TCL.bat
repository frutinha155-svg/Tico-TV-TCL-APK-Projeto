@echo off
chcp 65001 >nul
title Instalador Tico TV na TCL Android TV (via ADB Wi-Fi)
echo ========================================================
echo   INSTALADOR DO APK TICO TV NA SUA TV ANDROID TCL
echo ========================================================
echo.
echo Coloque o arquivo Tico-TV-TCL.apk nesta mesma pasta!
echo Na TV TCL: Configuracoes ^> Preferencias do dispositivo ^>
echo   Sobre ^> clique 7x em "Versao" ^> Opcoes do desenvolvedor ^>
echo   ative "Depuracao USB" / "Depuracao de rede".
echo.
if not exist "Tico-TV-TCL.apk" (
    echo [ERRO] Nao encontrei o arquivo Tico-TV-TCL.apk nesta pasta!
    echo Baixe o APK gerado no GitHub Actions e coloque aqui.
    pause
    exit /b
)
set /p TVIP=Digite o IP da sua TV TCL (ex: 192.168.0.15): 
echo.
echo Conectando na TV TCL em %TVIP%:5555 ...
adb connect %TVIP%:5555
echo.
echo Se aparecer um aviso na tela da TV TCL, clique em PERMITIR!
pause
echo.
echo Instalando Tico-TV-TCL.apk ...
adb -s %TVIP%:5555 install -r "Tico-TV-TCL.apk"
echo.
echo Pronto! O icone "Tico TV" ja aparece na tela inicial da sua TCL.
pause
