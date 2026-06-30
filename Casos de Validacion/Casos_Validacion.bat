@echo off
setlocal enabledelayedexpansion

:: Define los números y los decimales
set numeros=3 4 7 8 23 28 40 41 61 68 72 73 79 80
set decimales="0,05" "0,025" "0,01375" "0,0125"

:: Iterar sobre los números
for %%n in (%numeros%) do (
    :: Construir el nombre del archivo de salida
    set "archivo_salida=resultado_%%n.txt"
    
    :: Limpiar el archivo antes de escribir
    echo. > !archivo_salida!
    
    echo Ejecutando para N=%%n >> !archivo_salida!
    
    :: Iterar sobre los decimales y ejecutar el comando
    for %%d in (%decimales%) do (
        :: Ejecutar el comando y redirigir la salida al archivo
        .\AG-n_Reinas.exe %%n 100 10000 TOUR ONEP FLIP 0,85 %%d >> !archivo_salida!
    )
    
    echo Resultados guardados en !archivo_salida!
)

echo Todas las ejecuciones han finalizado.
pause
