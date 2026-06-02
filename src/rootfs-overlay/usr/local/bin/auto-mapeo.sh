#!/bin/sh
echo "=== AUTO-MAPEO MEDNAFEN ===" > /tmp/mapeo.log
date >> /tmp/mapeo.log
sleep 5

rm -f /home/pi/.mednafen/mednafen.cfg
rm -f /.mednafen/mednafen.cfg
rm -f /root/.mednafen/mednafen.cfg

mkdir -p /home/pi/.mednafen
cat > /home/pi/.mednafen/mednafen.cfg << 'CFG'
sound 1
sound.driver alsa
sound.device hw:0
sound.rate 44100
command.exit keyboard 0x0 69
nes.stretch aspect_int
nes.input.port1 gamepad
snes.input.port1 gamepad
gba.input.builtin gamepad
CFG

export HOME=/home/pi
export MEDNAFEN_ALLOWMULTI=1
ROM=$(ls /home/pi/roms/*.nes 2>/dev/null | head -1)
[ -z "$ROM" ] && exit 1

/usr/bin/mednafen -force_module nes "$ROM" > /tmp/mednafen-out.txt 2>&1 &
MEDPID=$!
sleep 10
kill -TERM $MEDPID 2>/dev/null
sleep 3
kill -9 $MEDPID 2>/dev/null

# Resultado en /home/pi/ (persiste)
{
    echo "=== JOYSTICK LINES (lo que Mednafen escribió) ==="
    grep "joystick" /home/pi/.mednafen/mednafen.cfg
    echo ""
    echo "=== NES gamepad lines ==="
    grep "nes.input.port1.gamepad" /home/pi/.mednafen/mednafen.cfg
    echo ""
    echo "=== Verbose Mednafen primeras 40 lineas ==="
    head -40 /tmp/mednafen-out.txt
} > /home/pi/RESULTADO.txt

# Marca de finalizado para que el usuario sepa
touch /home/pi/AUTO-MAPEO-LISTO
