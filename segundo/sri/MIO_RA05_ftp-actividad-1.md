# 🚀 Guía Rápida: Cómo entrar por FTP en Windows y Linux (ftp.scene.org)

Usa esta guía en clase para iniciar sesión rápidamente desde cualquier sistema operativo utilizando el protocolo FTP puro (Puerto 21).

## 🪟 Opción A: Desde Windows (CMD o PowerShell)

1. Abre el **Símbolo del sistema (CMD)** o **PowerShell** y ejecuta:
   ```cmd
   ftp -A ftp.scene.org
   ```
   *(Nota: El parámetro `-A` activa el modo anónimo de forma nativa en Windows y ayuda a saltar bloqueos del cortafuegos de clase).*

2. Si el comando anterior te pide credenciales, introduce:
   * **Usuario:** `anonymous`
   * **Contraseña:** `alumno@ies.com` *(Al escribir la contraseña no se verá nada en pantalla. Escríbela a ciegas y pulsa Enter).*

---

## 🐧 Opción B: Desde Linux (Terminal)

1. Abre la **Terminal** y conéctate directamente escribiendo:
   ```bash
   ftp ftp.scene.org
   ```

2. Introduce las credenciales de acceso público cuando te las solicite:
   * **Usuario:** `anonymous` y pulsa Enter.
   * **Contraseña:** `alumno@ies.com` y pulsa Enter. *(La terminal de Linux mantiene el cursor oculto mientras escribes la clave por seguridad).*

---

## 💡 Recordatorio de ayuda
Una vez que veas el mensaje `230 Login successful`, estarás dentro del servidor FTP puro. Si no recuerdas la sintaxis de las operaciones de archivos, escribe el comando de asistencia del protocolo:
```bash
help
```
