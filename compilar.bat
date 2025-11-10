@echo off
cls
title Compilador de l'App de Paperera (Versio Final)

:: ===================================================================
:: CONFIGURACIO - Canvia aquests valors si cal
:: ===================================================================
set SCRIPT_NAME=buidar_paperera_v3.py
set EXE_NAME=BuidarPaperera
set ICON_NAME=paperera.ico
:: ===================================================================

echo.
echo ===========================================
echo    SCRIPT PER ACTUALITZAR I COMPILAR (ADMIN)
echo ===========================================
echo.
echo   Script a compilar: %SCRIPT_NAME%
echo   Nom de l'executable: %EXE_NAME%.exe
echo   Icona a utilitzar: %ICON_NAME%
echo.
echo Aquest script demanara permisos d'administrador.
echo.
pause
echo.

:: 1. Neteja de directoris i arxius antics
echo --- Pas 1: Netejant directoris i arxius antics ---
if exist "build" (
    echo Esborrant la carpeta 'build'...
    rmdir /s /q "build"
)
if exist "dist" (
    echo Esborrant la carpeta 'dist'...
    rmdir /s /q "dist"
)
if exist "%EXE_NAME%.spec" (
    echo Esborrant l'arxiu de configuracio '%EXE_NAME%.spec'...
    del /q "%EXE_NAME%.spec"
)
echo Neteja finalitzada.
echo.

:: 2. Compilacio amb PyInstaller
echo --- Pas 2: Iniciant la compilacio amb PyInstaller ---
echo.
pyinstaller --onefile --windowed --name "%EXE_NAME%" --icon="%ICON_NAME%" --uac-admin "%SCRIPT_NAME%"
echo.

:: 3. Verificacio final
echo --- Pas 3: Verificacio ---
if exist "dist\%EXE_NAME%.exe" (
    echo.
    echo ====================================================
    :: CORRECCIO: Escapem els caracters > i < amb ^
    echo                ^>^>^> EXIT! ^<^<^<
    echo L'arxiu %EXE_NAME%.exe s'ha creat correctament.
    echo Ara demanara permisos d'administrador en executar-se.
    echo ====================================================
    echo.
) else (
    echo.
    echo ====================================================
    :: CORRECCIO: Escapem els caracters > i < amb ^
    echo               ^>^>^> ERROR! ^<^<^<
    echo Alguna cosa ha fallat durant la compilacio.
    echo Revisa els missatges de PyInstaller a dalt.
    echo ====================================================
    echo.
)

pause