<h1 align="center">Contra Shattered Soldier</h1>
<p align="center"><strong>Port por Dani · R36S</strong><br>PS2 · 50 FPS</p>
<p align="center">
  <a href="https://github.com/Riosporteador124/contra-shattered-soldier-r36s/releases/tag/r36s-2026-12-23"><img src="contra.webp" width="760" alt="DANI Shattered Steel · R36S Port"></a>
</p>
<p align="center">
  <a href="https://github.com/Riosporteador124/contra-shattered-soldier-r36s/releases/download/r36s-2026-12-23/contra-shattered-soldier-r36s.zip"><img src="https://img.shields.io/badge/Descargar_port-ZIP-c81f35?style=for-the-badge" alt="Descargar port en ZIP"></a>
  <a href="https://riosporteador124.github.io/ports-by-dani/#ports"><img src="https://img.shields.io/badge/Ports_by_Dani-Catálogo-24292f?style=for-the-badge" alt="Catálogo de Ports by Dani"></a>
</p>
<p align="center"><a href="#cómo-instalar-contra-shattered-soldier-en-r36s">Instalación</a> · <a href="#controles-de-contra-shattered-soldier">Controles</a> · <a href="#si-el-juego-no-arranca">Ayuda</a> · <a href="https://github.com/Riosporteador124/contra-shattered-soldier-r36s/releases/tag/r36s-2026-12-23">Ver release</a></p>

**Sistemas compatibles según Dani** · dArkOSClone · ArkOSClone · dArkOSRE · dArkOSEN · DavOS

ZIP · 12,1 MiB

> **Necesitas tu propia copia original de Contra Shattered Soldier para PS2.** Coloca la ISO de tu copia en `ports/contrashatteredsoldier/gamedata/`. El juego y la ISO no están incluidos.

## Código del port

[Explorar el código en GitHub](src/) · [Contra Shattered Soldier.sh](src/Contra%20Shattered%20Soldier.sh)

El lanzador verifica la ISO de PS2 y configura el entorno de ejecución. Los scripts de compatibilidad detectan el sistema y seleccionan las bibliotecas.

- [portcompat.sh](src/contrashatteredsoldier/compat/portcompat.sh)
- [portlibs.sh](src/contrashatteredsoldier/compat/portlibs.sh)

La carpeta `src/` reúne los archivos de código disponibles en el paquete de distribución. Es una publicación parcial. Faltan componentes para recompilar el port completo desde cero. Para jugar, descarga el ZIP de [Releases](https://github.com/Riosporteador124/contra-shattered-soldier-r36s/releases/latest) y usa tu propia copia del juego.

## Rendimiento en R36S

**50 FPS estables** en R36S según las pruebas de Dani en dArkOSClone, dArkOSEN, dArkOSRE y ArkOSClone.

## ISO necesaria

| Edición | Tamaño exacto de la ISO | Carpeta de destino |
| --- | ---: | --- |
| Europa PAL · `SLES_512.84` | 4 698 669 056 bytes | `contrashatteredsoldier/gamedata/` |

Esta revisión corrige el arranque y la música PAL. Si ya tienes un archivo `disc.pal` preparado, puedes conservarlo. El lanzador le da prioridad. Para usar la ISO, deja solo la ISO en esa carpeta. No la renombres a `disc.pal`.

Port de PS2 por Dani para Linux ARM64 con SDL2 y OpenGL ES. El lanzador verifica la ISO directamente, sin conversión.

## Cómo instalar Contra Shattered Soldier en R36S

1. Descarga [contra-shattered-soldier-r36s.zip](https://github.com/Riosporteador124/contra-shattered-soldier-r36s/releases/download/r36s-2026-12-23/contra-shattered-soldier-r36s.zip) y extrae su contenido en la carpeta `ports` de tu microSD. Usa la carpeta donde ya tienes tus otros ports.
2. Comprueba que `Contra Shattered Soldier.sh` y la carpeta `contrashatteredsoldier/` estén directamente dentro de `ports/`. Si al descomprimir se creó una carpeta adicional, mueve ambos elementos un nivel arriba.
3. Copia **una sola ISO** de la edición `SLES_512.84` en `ports/contrashatteredsoldier/gamedata/`. Usa la ISO europea PAL. El archivo supera los 4 GiB y no cabe en FAT32. Si usas la ISO, retira cualquier archivo `disc.pal` de esa carpeta y guárdalo aparte.
4. Expulsa la microSD de forma segura, colócala en la consola apagada y enciéndela.
5. Entra en **Ports → Contra Shattered Soldier**. Espera a que el lanzador verifique la ISO. El juego se inicia directamente, sin conversión.

### Ejemplo de ubicación de los archivos

```text
ports/Contra Shattered Soldier.sh
ports/contrashatteredsoldier/gamedata/contrashatteredsoldier.iso
```

El nombre de la ISO es solo un ejemplo. Conserva el resto de los archivos extraídos del ZIP.

## Controles de Contra Shattered Soldier

### Atajos en R36S

- **Cruceta o stick izquierdo** para moverte.
- **R3** para mostrar u ocultar los FPS.
- **Select + Start** para salir.

### Acciones del juego

Los símbolos corresponden al [mando original de PS2](https://voperri.weebly.com/contra-shattered-soldier-wiki.html). La asignación de los botones A, B, X e Y de la R36S puede variar según el perfil de controles.

| Botón PS2 | Acción |
| --- | --- |
| □ | Disparar |
| × | Saltar |
| ○ | Cargar el disparo |
| L1 / R1 | Cambiar de arma |
| L2 | Fijar la dirección de disparo mientras te mueves |
| R2 | Apuntar sin desplazarte |
| Start | Pausar |

## Partidas guardadas

Antes de actualizar, guarda una copia de la carpeta `state/` del juego. Las partidas se almacenan en `state/contra.ps2`.

## Si el juego no arranca

Consulta `logs/ports.log` dentro de la carpeta del juego. Comprueba el tamaño y el SHA-256 de la ISO con `VERSION REQUERIDA.txt`. Para comprobar el ZIP descargado, usa [SHA256SUMS.txt](https://github.com/Riosporteador124/contra-shattered-soldier-r36s/releases/download/r36s-2026-12-23/SHA256SUMS.txt).

Los créditos y avisos de terceros se encuentran en `compat/THIRD_PARTY.md`, `compat/COPYING.txt` y `compat/PS2-RUNTIME-LICENSE.txt` dentro del paquete.

## Créditos y licencias

Port para Linux ARM por **Dani**. Los derechos del juego y sus recursos corresponden a sus autores. Cada componente de terceros conserva su licencia. Consulta los avisos incluidos en la descarga.
