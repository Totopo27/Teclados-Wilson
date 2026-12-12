# Guía de Conexión Mac - iPad (Modo Concierto)

Esta guía explica paso a paso cómo conectar tu iPad a la Mac por cable USB para tocar los Teclados Wilson con latencia cero. Contás con dos escenarios detallados según tu entorno de trabajo.

---

## Escenario 1: En Casa / Ensayo (Mac conectada a Wi-Fi, iPad por cable USB)
*Usá este método cuando estés en tu casa o estudio y tu Mac tenga conexión a internet activa, pero quieras que el iPad envíe los datos estrictamente por el cable físico para no tener retraso inalámbrico.*

### Paso 1: Configurar "Compartir Internet" en la Mac (Solo una vez)
1. Conectá el iPad a la Mac usando el cable USB-Lightning original.
2. En tu Mac, hacé clic en el menú Apple () > **Configuración del Sistema** (o Preferencias).
3. Andá a **General** > **Compartir**.
4. Buscá **Compartir Internet** y hacé clic en el ícono de información "i" (o Detalles) a su derecha:
   - **Compartir conexión desde:** Wi-Fi
   - **Hacia las computadoras usando:** Marcá la casilla **iPad USB** (o iPhone USB).
5. Dale a "Aceptar" y encendé el interruptor principal de **Compartir Internet** (si pide confirmación, seleccioná "Iniciar").

### Paso 2: Aislar el iPad
1. En el iPad, abrí la app **Configuración** y **apagá el Wi-Fi**. Esto fuerza a que todo el tráfico viaje exclusivamente a través del cable físico.

### Paso 3: Arrancar los Servidores en la Mac
Abrí la Terminal en tu Mac con dos pestañas (`Cmd + T` para la segunda):

- **Pestaña 1 (Teclados visuales):**
  ```bash
  cd /Users/byron/Documents/tecladosXen/wilson-t41-hex-keyboard-main/hexgrid-workspace
  python3 -m http.server 8080
  ```
- **Pestaña 2 (Estación midiControl):**
  ```bash
  cd /Users/byron/Documents/tecladosXen/midiControl
  npm run start:lan
  ```
  *(Importante: `npm run start:lan` —equivalente a `node start.js --lan`— abre el servidor fuera de `127.0.0.1` y autoriza automáticamente la IP USB `192.168.2.1` y el puerto `8080` de los Teclados Wilson).*

### Paso 4: Abrir las pantallas
1. **En la Mac:** Abrí Safari y entrá a:
   👉 `http://localhost:3000` (MIDI & OSC Console).
2. **En el iPad:** Abrí Safari y entrá a la IP directa del cable:
   👉 **`http://192.168.2.1:8080/index.html`**
3. En el panel de **OSC Connection** del teclado, verificá que ambos LEDs queden en verde, marcá **Enable OSC**, dejá **Target IP** en `127.0.0.1` (la Mac se reenvía el OSC a sí misma) y ¡a tocar!

---

## Escenario 2: 100% Offline (El Día del Concierto - Sin Wi-Fi ni Internet)
*Este es el método definitivo para tocar en vivo en un teatro, sala o festival donde no hay Wi-Fi o donde apagás todas las radios inalámbricas para evitar interferencias.*

### El Secreto Técnico (Cómo funciona):
No necesitás Wi-Fi, ni routers, ni configurar "Compartir Internet". Al enchufar el cable, Apple crea automáticamente una red privada punto a punto de cable llamada **IPv6 Link-Local**. En esta red, tu Mac se anuncia solita con el nombre **`Byrons-MacBook-Pro.local`** (Bonjour).

### Paso 1: Conectar los equipos y apagar radios
1. Conectá el iPad a la Mac con el cable USB-Lightning original.
2. **En el iPad:** Abrí la app **Configuración** y **apagá el Wi-Fi y el Bluetooth**.
3. **En la Mac:** Podés apagar el Wi-Fi si querés; no hace falta tener ninguna conexión inalámbrica activa.

### Paso 2: Arrancar los Servidores en la Mac
Abrí la Terminal en tu Mac en dos pestañas separadas:

- **Pestaña 1 (Teclados visuales):**
  ```bash
  cd /Users/byron/Documents/tecladosXen/wilson-t41-hex-keyboard-main/hexgrid-workspace
  python3 -m http.server 8080
  ```
  *(Importante: Ejecutarlo tal cual, sin flags como `--bind`, para que escuche en modo dual `::` y acepte el cable).*

- **Pestaña 2 (Estación midiControl):**
  ```bash
  cd /Users/byron/Documents/tecladosXen/midiControl
  npm start -- --host=::
  ```
  *(Crucial: `--host=::` le ordena al servidor escuchar en las interfaces de cable IPv6 del iPad y habilita automáticamente los orígenes `.local` de tu Mac en el puerto `8080`).*

### Paso 3: Abrir las pantallas y tocar en vivo
1. **En la Mac:** Abrí Safari y entrá a:
   👉 `http://localhost:3000` (Consola de Monitoreo).
2. **En el iPad:**
   - Abrí Safari en una **Pestaña Privada** (Modo Incógnito / Privado). Esto es fundamental para evitar que Safari intente forzar HTTPS con candado por error.
   - Escribí exactamente la siguiente dirección en la barra:
     👉 **`http://Byrons-MacBook-Pro.local:8080/index.html`**
     *(Asegurate de incluir `http://` sin la letra "s" y terminar en `/index.html`)*.
3. **En el panel OSC del teclado:**
   - Dejá **Target IP** en **`127.0.0.1`**.
   - Verificá que el puerto UDP sea el de tu sintetizador (ej. `57120` para SuperCollider).
   - Marcá la casilla de **Habilitar OSC** y empezá a tocar.

---

## Opcional: Abrir los Teclados Wilson en el navegador de la Mac
Si querés probar o tocar los teclados directamente desde Safari o Chrome en tu computadora (junto con el iPad, o sin usar el iPad):

1. Asegurate de tener corriendo los dos servidores en Terminal:
   - **Pestaña 1 (`hexgrid-workspace`):** `python3 -m http.server 8080`
   - **Pestaña 2 (`midiControl`):** podés usar el modo que ya tengas abierto (`npm run start:lan` o `npm start -- --host=::` si también conectás el iPad, o simplemente `npm start` si solo vas a usar la Mac).
2. Abrí Safari o Chrome en tu Mac y entrá a:
   👉 **`http://127.0.0.1:8080/index.html`** *(o `http://localhost:8080/index.html`; usar `127.0.0.1` es preferible cuando usás `npm run start:lan` porque conecta directo por IPv4 sin esperar resolución `::1`)*.
3. Elegí tu teclado, verificá que ambos LEDs de **OSC Connection** estén en verde, marcá **Enable OSC** y dejá **Target IP** en `127.0.0.1` (puerto `57120`).

---

## Opcional: Operar `midiControl` 100% desde la Terminal (sin navegador en la Mac)
Abrir `http://localhost:3000` en Safari de la Mac es **opcional**: `start.js` (`npm run start:lan` o `npm start -- --host=::`) ya expone en la propia Terminal un monitor en vivo y un gestor interactivo de dispositivos. *(Nota: no uses `npm run bridge`, ya que ese modo no levanta el servidor WebSocket `:8081` que necesita el iPad).*

### Atajos en vivo en la Terminal
En macOS, `Option` funciona como `Alt`:
- **`Option + T`**: Ver tabla en terminal de mensajes **MIDI**.
- **`Option + O`**: Ver tabla en terminal de datagramas **OSC**.
- **`Option + D`**: Abrir el **Gestor de Dispositivos MIDI** (`midi-dispositivos>`).
- **`Option + B`**: Conmutar el modo **Bypass / Zero-Overhead** (silencia la telemetría en pantalla manteniendo el tráfico MIDI/OSC al 100%).
- **`Option + P`**: **Pánico Global** (`All Notes Off` multicanal).
- **`Ctrl + C`**: Detener la estación de forma segura.

### Gestionar puertos MIDI y destinos OSC desde consola (`Option + D`)
Al presionar `Option + D` se lista el inventario de puertos y aparece el prompt `midi-dispositivos>`:
- `ls` *(o `list`)*: Volver a mostrar los puertos MIDI de entrada y salida con su índice y estado.
- `in <índice|nombre|off>`: Conectar un puerto MIDI de entrada o desactivarlo (`off` / `none`). *(Desde consola activa un puerto IN a la vez; para múltiples entradas simultáneas usá el dashboard web).*
- `out <índice|nombre|off>`: Conectar un puerto MIDI de salida o desactivarlo (`off` / `none`).
- `osc-target <ip> <puerto>`: Agregar un destino UDP OSC adicional (el predeterminado es `127.0.0.1:57120`).
- `midi` / `osc` / `panic`: Consultar tablas o disparar Pánico sin salir del gestor.
- **`Enter`** *(vacío)*, `q` o `exit`: Volver al modo centinela en vivo.

### Preseleccionar puertos MIDI desde el arranque
También podés elegir entrada y salida por índice o por nombre al iniciar el servidor:
```bash
npm run start:lan -- --in 1 --out 2
# o en modo offline IPv6:
npm start -- --host=:: --in 1 --out 2
```

---

## Preguntas Frecuentes y Consejos Rápidos

- **¿Por qué en el iPad uso Pestaña Privada en el Escenario 2?**
  Las versiones modernas de Safari intentan autocompletar con `https://` (cifrado). Como Python es un servidor local simple (HTTP sin candado), el intento de HTTPS generaría un error `400 Bad Request`. La pestaña privada garantiza que Safari respete `http://` plano.
- **¿Por qué necesito `npm run start:lan` (o `--host=::`) en `midiControl`?**
  Por seguridad, `npm start` por defecto inicia aislado en `127.0.0.1` (solo acepta conexiones de la propia Mac). Al usar `npm run start:lan` (Escenario 1) o `npm start -- --host=::` (Escenario 2 offline IPv6), `midiControl` se abre al cable del iPad y autoriza automáticamente las IPs locales de tu Mac y su nombre `.local` Bonjour en el puerto `8080`. Solo necesitarías `--allow-origin=...` (o `ALLOWED_ORIGINS`) si usaras un dominio personalizado externo.
- **¿Por qué el Target IP siempre es 127.0.0.1?**
  Porque el iPad le entrega las notas al servidor `midiControl` en tu Mac, y luego es la propia Mac la que le despacha el OSC internamente a SuperCollider o tu DAW dentro de la misma máquina.
