@echo off
title Herramienta de Diagnostico de Red
:menu
cls
echo menu de diagnostico de Red
echo 1. Verificacion de Bucle Local (Loopback)
echo 2. Obtener IP de la placa (ipconfig)
echo 3. Prueba de Conectividad Estandard
echo 4. Monitoreo Continuo (Ctrl+C para detener)
echo 5. Definir Cantidad de Paquetes (10 paquetes)
echo 6. Prueba de Carga (Paquetes de 1000 bytes)
echo 7. Resolucion de Nombres (IP a Hostname)
echo 8. Consulta de DNS (nslookup)
echo 9. Trazar Ruta de Red (tracert)
echo 10. Salir

set /p opcion=Seleccione una opcion (1-8):
if %opcion%==1 goto loopback
if %opcion%==2 goto ipconfig
if %opcion%==3 goto estandar
if %opcion%==4 goto continuo
if %opcion%==5 goto cantidad
if %opcion%==6 goto carga
if %opcion%==7 goto resolucion
if %opcion%==8 goto dns
if %opcion%==9 goto ruta
if %opcion%==10 exit
goto menu

:loopback
echo Ejecutado ping a 137.0.0.1...
ping 127.0.0.1
pause
goto menu

:ipconfig
echo Mostrado configurado de red...
ipconfig | findstr/i "IPv4"
pause
goto menu

:estandar 
set /p url=Ingrese la URL a la que desea hacer ping:
ping %url%
pause
goto menu

:continuo
set /p url=Ingrese la URL para monitoreo continuo: 
echo Presione Ctrl+C para detener el proceso en cualquier momento.
ping %url% -t
pause
goto menu

:cantidad
set /p url=Ingrese la URL para enviar 10 paquetes: 
ping -n 10 %url%
pause
goto menu

:carga
set /p url=Ingrese la URL para prueba de carga (1000 bytes): 
ping -l 1000 %url%
pause
goto menu

:resolucion
set /p ip=Ingrese la direccion IP para resolver nombre: 
ping -a %ip%
pause
goto menu

:dns
set /p dominio=Ingrese el dominio a consultar:
nslookup %dominio%
pause
goto menu

:ruta
set /p destino=Ingrese la URL o IP para trazar la ruta:
tracert %destino%
pause
goto menu