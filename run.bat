@echo off
gcc -Wall -Wextra -o maintenance main.c demande/demande.c equipment/equipment.c escalade/escalade.c "file des intervention/intervention.c" historique-stat/historique-stat.c maintenance/maintenance.c techniciens/techniciens.c
if %errorlevel% neq 0 (
    echo.
    echo Compilation failed!
    pause
    exit /b %errorlevel%
)
start cmd /c "maintenance.exe & pause"