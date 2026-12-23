# Contra Shattered Soldier · R36S

![DANI Shattered Steel · R36S Port](contra.webp)

**[Descargar Contra Shattered Soldier · 12,1 MiB](contra-shattered-soldier-r36s.zip?raw=true)**

| Edición | Tamaño exacto de la ISO | Carpeta de destino |
| --- | ---: | --- |
| Europa PAL · `SLES_512.84` | 4 698 669 056 bytes | `contrashatteredsoldier/gamedata/` |

Esta revisión corrige el arranque y la música PAL. Si ya tienes un archivo `disc.pal` preparado, puedes conservarlo. El lanzador le da prioridad. Para usar la ISO, deja solo la ISO en esa carpeta. No la renombres a `disc.pal`.

Adaptador de PS2 por Dani para Linux ARM64 con SDL2 y OpenGL ES. Necesitas tu propia ISO compatible. El ZIP no incluye la ISO ni un conversor.

## Instalación desde cero

1. Descarga el ZIP del adaptador y extráelo en la carpeta de **Ports** de la consola. El archivo `.sh` y la carpeta del juego deben quedar juntos.
2. Copia una sola ISO compatible en la carpeta indicada arriba. Para Contra, usa un sistema de archivos que admita archivos de más de 4 GiB. La ISO PAL supera el límite de FAT32.
3. Abre el juego desde **Ports**. Espera a que termine la verificación automática del primer arranque.

## Controles y partidas

- **Cruceta o stick izquierdo** para moverte.
- **R3** para mostrar u ocultar los FPS.
- **Select + Start** para salir.

Antes de actualizar, guarda una copia de la carpeta `state/` del juego. Las partidas se almacenan en `state/contra.ps2`.

## Si el juego no arranca

Consulta `logs/ports.log` dentro de la carpeta del juego. Comprueba el tamaño y el SHA-256 de la ISO con `VERSION REQUERIDA.txt`. Para comprobar el ZIP descargado, usa [SHA256SUMS.txt](SHA256SUMS.txt).

Los créditos y avisos de terceros se encuentran en `compat/THIRD_PARTY.md`, `compat/COPYING.txt` y `compat/PS2-RUNTIME-LICENSE.txt` dentro de el paquete.
