#!/bin/sh
# Genera mednafen.cfg con numeros de boton REALES
# Uso: generar-cfg.sh <btn_X> <btn_cuadrado> <btn_options> <btn_share> <eje_x_dpad> <eje_y_dpad>

if [ $# -ne 6 ]; then
    echo "Uso: $0 <btn_X> <btn_cuadrado> <btn_options> <btn_share> <eje_x> <eje_y>"
    echo "Ejemplo: $0 0 2 9 8 6 7"
    exit 1
fi

BTN_X=$1
BTN_SQ=$2
BTN_OPT=$3
BTN_SHR=$4
AX_X=$5
AX_Y=$6

GUID="0x0003054c0ce6811100008000d0000000"

BX=$(printf "0x%04x" $BTN_X)
BSQ=$(printf "0x%04x" $BTN_SQ)
BOPT=$(printf "0x%04x" $BTN_OPT)
BSHR=$(printf "0x%04x" $BTN_SHR)
UP="0x800c000${AX_Y}"
DN="0xc00c000${AX_Y}"
LF="0x800c000${AX_X}"
RG="0xc00c000${AX_X}"

mkdir -p /root/.mednafen /home/pi/.mednafen

generar() {
    cat > "$1" << EOF
;; Mednafen - DualSense mapeado
sound 1
sound.driver alsa
sound.device hw:0
sound.rate 44100
command.exit keyboard 0x0 69

nes.input.port1 gamepad
nes.input.port1.gamepad.a joystick ${GUID} ${BX}
nes.input.port1.gamepad.b joystick ${GUID} ${BSQ}
nes.input.port1.gamepad.start joystick ${GUID} ${BOPT}
nes.input.port1.gamepad.select joystick ${GUID} ${BSHR}
nes.input.port1.gamepad.up joystick ${GUID} ${UP}
nes.input.port1.gamepad.down joystick ${GUID} ${DN}
nes.input.port1.gamepad.left joystick ${GUID} ${LF}
nes.input.port1.gamepad.right joystick ${GUID} ${RG}

snes.input.port1 gamepad
snes.input.port1.gamepad.a joystick ${GUID} ${BX}
snes.input.port1.gamepad.b joystick ${GUID} ${BSQ}
snes.input.port1.gamepad.x joystick ${GUID} ${BX}
snes.input.port1.gamepad.y joystick ${GUID} ${BSQ}
snes.input.port1.gamepad.start joystick ${GUID} ${BOPT}
snes.input.port1.gamepad.select joystick ${GUID} ${BSHR}
snes.input.port1.gamepad.up joystick ${GUID} ${UP}
snes.input.port1.gamepad.down joystick ${GUID} ${DN}
snes.input.port1.gamepad.left joystick ${GUID} ${LF}
snes.input.port1.gamepad.right joystick ${GUID} ${RG}

snes_faust.input.port1 gamepad
snes_faust.input.port1.gamepad.a joystick ${GUID} ${BX}
snes_faust.input.port1.gamepad.b joystick ${GUID} ${BSQ}
snes_faust.input.port1.gamepad.x joystick ${GUID} ${BX}
snes_faust.input.port1.gamepad.y joystick ${GUID} ${BSQ}
snes_faust.input.port1.gamepad.start joystick ${GUID} ${BOPT}
snes_faust.input.port1.gamepad.select joystick ${GUID} ${BSHR}
snes_faust.input.port1.gamepad.up joystick ${GUID} ${UP}
snes_faust.input.port1.gamepad.down joystick ${GUID} ${DN}
snes_faust.input.port1.gamepad.left joystick ${GUID} ${LF}
snes_faust.input.port1.gamepad.right joystick ${GUID} ${RG}

gba.input.builtin gamepad
gba.input.builtin.gamepad.a joystick ${GUID} ${BX}
gba.input.builtin.gamepad.b joystick ${GUID} ${BSQ}
gba.input.builtin.gamepad.start joystick ${GUID} ${BOPT}
gba.input.builtin.gamepad.select joystick ${GUID} ${BSHR}
gba.input.builtin.gamepad.up joystick ${GUID} ${UP}
gba.input.builtin.gamepad.down joystick ${GUID} ${DN}
gba.input.builtin.gamepad.left joystick ${GUID} ${LF}
gba.input.builtin.gamepad.right joystick ${GUID} ${RG}

gb.input.builtin gamepad
gb.input.builtin.gamepad.a joystick ${GUID} ${BX}
gb.input.builtin.gamepad.b joystick ${GUID} ${BSQ}
gb.input.builtin.gamepad.start joystick ${GUID} ${BOPT}
gb.input.builtin.gamepad.select joystick ${GUID} ${BSHR}
gb.input.builtin.gamepad.up joystick ${GUID} ${UP}
gb.input.builtin.gamepad.down joystick ${GUID} ${DN}
gb.input.builtin.gamepad.left joystick ${GUID} ${LF}
gb.input.builtin.gamepad.right joystick ${GUID} ${RG}

;; Escalado
nes.stretch full
snes.stretch full
snes_faust.stretch full
gba.stretch full
gb.stretch full

;; Optimizaciones
snes_faust.resamp_quality 3
snes.resamp_quality 3
gba.resamp_quality 3
video.glvsync 0
EOF
}

generar /root/.mednafen/mednafen.cfg
generar /home/pi/.mednafen/mednafen.cfg

echo "OK: mednafen.cfg generado"
echo "Lineas joystick: $(grep -c joystick /home/pi/.mednafen/mednafen.cfg)"
echo ""
echo "Ahora prueba con: /usr/bin/mednafen -force_module nes /home/pi/roms/<rom>.nes"
