# Mapa MIDI en Vivo — Teclado D'Alessandro CPS (Estrategia Híbrida B + C)

Este documento describe el protocolo bidireccional entre **Max / Ableton Live** → **IAC Driver** → **`midiControl`** → **WebSocket `:8081`** → **iPad (`dalessandro-cps.html`)**.

---

## Modo B — Selección de los 757 Presets (`Bank Select CC 0` + `Program Change`)

Enviar `CC 0` (Bank Select MSB `0..49`) seguido de `Program Change` (`0..N-1`) en cualquier canal MIDI (`1..16`).  
El reemplazo es **atómico** y conmuta automáticamente las *Split Keys* (*pigtails* `4/5`, `10/11`, `18/19`, `38/39`) cuando el preset lo requiere.

*(En Ableton Live, si el campo `Bank` muestra rango `1–128`, sumá `1` al `CC 0` y al `PC` mostrados abajo; por ejemplo `CC 0 = 0, PC = 0` equivale a `Bank 1, Pgm 1`).*

### 1. CPS Subsets (`610` presets — Bancos `0..23`)

| `CC 0` (Banco) | Estructura | Subtipo | Cantidad | Rango `PC` (0-based) |
| :---: | :--- | :--- | :---: | :---: |
| **0** | `3)6 Eikosany` | `Dyanies` | 90 | `0..89` |
| **1** | `3)6 Eikosany` | `Trianies` | 120 | `0..119` |
| **2** | `3)6 Eikosany` | `Tetranies` | 30 | `0..29` |
| **3** | `3)6 Eikosany` | `Hexanies` | 30 | `0..29` |
| **4** | `3)6 Eikosany` | `Dekanies` | 12 | `0..11` |
| **5** | `2)6 Pentadekany` | `Dyanies` | 60 | `0..59` |
| **6** | `2)6 Pentadekany` | `Trianies` | 20 | `0..19` |
| **7** | `2)6 Pentadekany` | `Pentanies` | 6 | `0..5` |
| **8** | `2)6 Pentadekany` | `Hexanies` | 15 | `0..14` |
| **9** | `2)6 Pentadekany` | `Dekanies` | 6 | `0..5` |
| **10** | `4)6 Pentadekany` *(+5 espejo)* | `Dyanies` | 60 | `0..59` |
| **11** | `4)6 Pentadekany` | `Trianies` | 20 | `0..19` |
| **12** | `4)6 Pentadekany` | `Pentanies` | 6 | `0..5` |
| **13** | `4)6 Pentadekany` | `Hexanies` | 15 | `0..14` |
| **14** | `4)6 Pentadekany` | `Dekanies` | 6 | `0..5` |
| **15** | `1)6 Hexany` | `Dyanies` | 15 | `0..14` |
| **16** | `1)6 Hexany` | `Trianies` | 20 | `0..19` |
| **17** | `1)6 Hexany` | `Tetranies` | 15 | `0..14` |
| **18** | `1)6 Hexany` | `Pentanies` | 6 | `0..5` |
| **19** | `5)6 Hexany` *(+4 espejo)* | `Dyanies` | 15 | `0..14` |
| **20** | `5)6 Hexany` | `Trianies` | 20 | `0..19` |
| **21** | `5)6 Hexany` | `Tetranies` | 15 | `0..14` |
| **22** | `5)6 Hexany` | `Pentanies` | 6 | `0..5` |
| **23** | `0)6 & 6)6 Monany` | `Monanies` (`0)6` = `PC 0`, `6)6` = `PC 1`) | 2 | `0..1` |

### 2. Secuencia Ptolemaica (`45` presets — Bancos `24..29`)

| `CC 0` (Banco) | Colección | Cantidad | Rango `PC` |
| :---: | :--- | :---: | :---: |
| **24** | Escala pentatónica | 8 | `0..7` |
| **25** | Escala diatónica | 8 | `0..7` |
| **26** | Tetracordio Mayor | 7 | `0..6` |
| **27** | Tetracordio Mayor (Recíproco) | 8 | `0..7` |
| **28** | Tetracordio Menor | 7 | `0..6` |
| **29** | Tetracordio Menor (Recíproco) | 7 | `0..6` |

### 3. 10 Géneros de Ptolomeo (`102` presets — Bancos `30..49`, par = Otonal, impar +1 = Recíproco)

| `CC 0` Otonal / Recíproco | Género | Cantidad c/u | Rango `PC` |
| :---: | :--- | :---: | :---: |
| **30** / **31** | Enarmónico de Arquitas | 4 | `0..3` |
| **32** / **33** | Cromático de Arquitas | 2 | `0..1` |
| **34** / **35** | Cromático blando de Ptolomeo | 4 | `0..3` |
| **36** / **37** | Cromático tenso de Ptolomeo | 7 | `0..6` |
| **38** / **39** | Diatónico tónico de Arquitas/Ptolomeo | 8 | `0..7` |
| **40** / **41** | Diatónico de Dídimo | 7 | `0..6` |
| **42** / **43** | Diatónico blando de Ptolomeo | 4 | `0..3` |
| **44** / **45** | Diatónico ditónico de Ptolomeo | 2 | `0..1` |
| **46** / **47** | Diatónico tenso de Ptolomeo | 8 | `0..7` |
| **48** / **49** | Diatónico equitativo de Ptolomeo | 5 | `0..4` |

---

## Modo C — Iluminación Libre por Grados Reales (Canal 16)

El canal MIDI **16** (configurable en `midiControl` con `--control-channel=<1..16|0>`) queda **aislado** de `/mnote` OSC UDP, del Virtual Proxy y del MIDI OUT físico para no disparar audio en el sintetizador:

- **`Note On` (`0–41`, `vel > 0`)**: Enciende el Grado Real correspondiente y conmuta su *Split Key* si es un *pigtail*.
- **`Note Off` (`0–41`)** *(o `Note On` con `vel = 0`)*: Apaga ese grado sin reconstruir el teclado SVG.
- **`CC 123` (All Notes Off)** o **`CC 120` (All Sound Off)**: Apaga todos los grados iluminados.

---

## Puesta en Marcha Rápida con IAC Driver

1. En **Configuración de Audio MIDI** de macOS, verificá que **IAC Driver** esté en línea (`IAC Driver Bus 1`).
2. Arrancá `midiControl` apuntando al bus IAC como entrada (por índice o nombre), por ejemplo:
   ```bash
   npm run start:lan -- --in "IAC Driver Bus 1"
   ```
   *(Funciona incluso si activás el modo Bypass con `Option + B`, ya que `midi_control` sigue enviándose al iPad).*
3. Abrí `dalessandro-cps.html` en el iPad y enviá `CC 0` + `PC` o notas en Canal 16 desde Max (`ctlout` / `pgmout` / `noteout`) o Ableton Live hacia `IAC Driver Bus 1`.
