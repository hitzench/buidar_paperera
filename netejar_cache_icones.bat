@echo off
title Netejador de Cache d'Icones
echo Aquest script tancara temporalment l'Explorador de Windows per netejar la cache d'icones.
echo Es normal que l'escriptori i la barra de tasques desapareguin un moment.

taskkill /f /im explorer.exe

cd /d %userprofile%\AppData\Local
del /q IconCache.db

start explorer.exe

echo.
echo Fet! La cache s'ha netejat. Pot trigar uns segons en tornar a apareixer tot.