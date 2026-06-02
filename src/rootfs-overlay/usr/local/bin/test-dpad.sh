#!/bin/sh
clear
echo "================================================"
echo "  TEST DEL D-PAD DUALSENSE"
echo "================================================"
echo ""
echo "Mueve el D-pad del DualSense AHORA."
echo "Deberías ver lineas tipo:"
echo "  [JS] axis=6 val=-32767"
echo "  [KEY] LEFT PRESS"
echo "  [JS] axis=6 val=0"
echo "  [KEY] LEFT RELEASE"
echo ""
echo "Para salir: Ctrl+C"
echo "================================================"
echo ""
tail -f /tmp/bridge.log
