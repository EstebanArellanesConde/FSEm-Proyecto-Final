#!/bin/sh
clear
echo "==========================================="
echo "  MAPEO DUALSENSE - V2 con jstest"
echo "==========================================="
echo ""
modprobe hid_playstation 2>/dev/null
modprobe joydev 2>/dev/null
sleep 1
echo "Joysticks detectados:"
ls /dev/input/ | grep js
echo ""

if [ ! -e /dev/input/js0 ]; then
    echo "ERROR: no hay /dev/input/js0. Conecta DualSense."
    exit 1
fi

echo "==========================================="
echo "  ANOTA los numeros de cada boton:"
echo "==========================================="
echo ""
echo "  CRUZ (X)        ->  Boton: ___"
echo "  CUADRADO        ->  Boton: ___"
echo "  OPTIONS         ->  Boton: ___"
echo "  SHARE           ->  Boton: ___"
echo "  D-pad ARRIBA    ->  Eje __ valor negativo"
echo "  D-pad ABAJO     ->  Eje __ valor positivo"
echo "  D-pad IZQUIERDA ->  Eje __ valor negativo"
echo "  D-pad DERECHA   ->  Eje __ valor positivo"
echo ""
echo "Para SALIR de jstest: Ctrl+C"
echo ""
printf "Presiona ENTER para lanzar jstest..."
read x

jstest /dev/input/js0

echo ""
echo "==========================================="
echo "  AHORA EJECUTA:"
echo "==========================================="
echo ""
echo "/usr/local/bin/generar-cfg.sh <X> <cuadrado> <options> <share> <eje_x_dpad> <eje_y_dpad>"
echo ""
echo "Ejemplo: /usr/local/bin/generar-cfg.sh 0 2 9 8 6 7"
echo ""
