@echo off
title Corujao Delivery - Cliente
color 0A
cd /d "%~dp0"

echo ========================================
echo   CORUJAO DELIVERY - TELA DO CLIENTE
echo ========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
    echo [ERRO] Node.js nao encontrado!
    echo Baixe e instale em: https://nodejs.org
    pause
    exit /b 1
)

echo Verificando dependencias...
if not exist "node_modules\leaflet" (
    echo Instalando pacotes - pode demorar na primeira vez...
    call npm install
    if errorlevel 1 (
        echo Falha no npm install.
        echo Tente abrir o terminal nesta pasta e digitar: npm install
        pause
        exit /b 1
    )
)

echo.
echo Iniciando servidor...
start "API Corujao" /min cmd /c "npm run server"
timeout /t 3 /nobreak >nul

echo Iniciando site do cliente...
start "Site Cliente" /min cmd /c "npm run dev"
timeout /t 6 /nobreak >nul

echo Abrindo a loja...
start "" "http://localhost:5173"

echo.
echo ========================================
echo  Loja: http://localhost:5173
echo  NAO FECHE esta janela enquanto usar.
echo ========================================
pause
