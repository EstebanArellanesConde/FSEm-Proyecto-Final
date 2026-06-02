# Consola Retro Embebida - Raspberry Pi 4

Este repositorio contiene el código fuente, configuraciones y documentación para una consola de videojuegos retro construida como un sistema embebido de propósito específico. Desarrollado como proyecto final para la asignatura de Fundamentos de Sistemas Embebidos.

## Descripción del Proyecto
El sistema transforma una Raspberry Pi 4 en una consola autónoma capaz de emular plataformas clásicas (NES, SNES, GBA, Game Boy). A diferencia de utilizar distribuciones de escritorio genéricas, este proyecto implementa un sistema operativo Linux mínimo compilado desde cero utilizando **Buildroot**. 

## Características Principales
* **Sistema Operativo a Medida:** Distro optimizada generada con Buildroot, logrando un tiempo de arranque de aproximadamente 12 segundos.
* **Gráficos Directos (KMS/DRM):** El frontend interactivo y el emulador renderizan directamente sobre el hardware sin necesidad de un servidor gráfico (X11 o Wayland) para reducir la latencia.
* **Plug & Play de ROMs:** Un daemon desarrollado en Python detecta automáticamente la inserción de memorias USB, pausando el sistema para importar nuevos juegos a la biblioteca.
* **Control Exclusivo por Gamepad:** Interfaz navegable en su totalidad mediante un control USB (ej. DualSense), prescindiendo completamente de teclado o ratón.
* **Emulación de Alto Rendimiento:** Integración de Mednafen configurado para operar a 60 FPS estables, con mapeo automatizado de controles.

## Estructura del Repositorio
* `/src/`: Archivos de configuración de Buildroot (`defconfig`, fragmentos del kernel, scripts de post-construcción).
* `/src/rootfs-overlay/`: Scripts de inicialización (BusyBox init), daemon de importación, binarios del frontend y configuraciones de emulación.
* `/doc/`: Documentación técnica del sistema y reportes de desarrollo.

## Autores
* **Esteban Arellanes Conde** - Arquitectura del sistema Linux base y compilación cruzada con Buildroot.
* **Francisco Silva Castro** - Desarrollo del frontend gráfico en Pygame y daemon de importación USB.
* **Alejandro Martínez Jiménez** - Integración y optimización de Mednafen, audio ALSA y scripts de mapeo de periféricos.
