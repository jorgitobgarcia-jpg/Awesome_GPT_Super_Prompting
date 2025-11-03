# 📱 Guía Completa de Módulos Magisk para NFC Gate

## 🎯 Objetivo
Esta guía proporciona herramientas automatizadas para buscar, descargar e instalar módulos de Magisk y Xposed que optimizan la aplicación **NFC Gate** en dispositivos Android rooteados.

---

## 📦 Archivos Incluidos

### Scripts de Automatización

1. **`magisk_nfc_module_finder.sh`** 
   - Busca y descarga módulos desde GitHub
   - Verifica disponibilidad de repositorios
   - Obtiene información de cada módulo
   - Busca módulos adicionales usando GitHub API

2. **`download_all_modules.sh`**
   - Descarga automática de TODOS los módulos verificados
   - Enlaces directos a releases oficiales
   - Clona repositorios que requieren compilación
   - Búsqueda adicional de módulos

3. **`nfc_module_installer.sh`**
   - Instala módulos automáticamente vía ADB
   - Verifica conexión y permisos root
   - Instala módulos .zip (Magisk) y .apk (Xposed)
   - Gestiona reinicio del dispositivo

4. **`search_nfc_modules.py`**
   - Búsqueda avanzada usando GitHub API
   - Genera resultados en JSON
   - Crea scripts de descarga personalizados
   - Obtiene información de releases

### Documentación

5. **`ENLACES_DESCARGA_NFC.txt`**
   - Lista completa de enlaces directos
   - Descripción de cada módulo
   - Comandos de instalación
   - Notas importantes y recursos

---

## 🚀 Uso Rápido

### Opción 1: Descarga Automática (Recomendado)

```bash
# Descargar todos los módulos automáticamente
./download_all_modules.sh

# Instalar en el dispositivo Android
./nfc_module_installer.sh
```

### Opción 2: Búsqueda y Descarga Manual

```bash
# Buscar módulos disponibles
./magisk_nfc_module_finder.sh

# Instalar módulos descargados
./nfc_module_installer.sh
```

### Opción 3: Búsqueda Avanzada con Python

```bash
# Requiere Python 3 y requests
pip3 install requests

# Ejecutar búsqueda avanzada
./search_nfc_modules.py

# Revisar resultados
cat nfc_modules_search_results.json
```

---

## 📋 Requisitos Previos

### En tu Computadora

- **Linux/macOS/WSL** (para ejecutar scripts bash)
- **ADB** (Android Debug Bridge) instalado
- **curl** o **wget** para descargas
- **git** para clonar repositorios
- **jq** (opcional, para parsear JSON)
- **Python 3** (opcional, para búsqueda avanzada)

```bash
# Instalar dependencias en Ubuntu/Debian
sudo apt update
sudo apt install adb curl git jq python3 python3-pip

# Instalar dependencias en macOS
brew install android-platform-tools curl git jq python3

# Instalar librería Python
pip3 install requests
```

### En tu Dispositivo Android

- **Android 8.0+** (recomendado Android 10+)
- **Root con Magisk** (versión 24.0+)
- **Depuración USB habilitada**
- **Espacio de almacenamiento** (mínimo 500 MB libre)
- **NFC Gate** instalado (opcional, pero recomendado)

---

## 📖 Guía Paso a Paso

### Paso 1: Preparar el Dispositivo

1. **Habilitar Depuración USB:**
   - Ve a `Ajustes` → `Acerca del teléfono`
   - Toca 7 veces en `Número de compilación`
   - Ve a `Ajustes` → `Opciones de desarrollador`
   - Activa `Depuración USB`

2. **Conectar el Dispositivo:**
   ```bash
   # Verificar conexión
   adb devices
   
   # Deberías ver algo como:
   # List of devices attached
   # ABC123456789    device
   ```

3. **Verificar Root:**
   ```bash
   adb shell su -c "id"
   # Debería mostrar: uid=0(root) gid=0(root)
   ```

### Paso 2: Descargar Módulos

```bash
# Opción A: Descarga completa automática
./download_all_modules.sh

# Opción B: Descarga selectiva
./magisk_nfc_module_finder.sh

# Los módulos se guardarán en: ./magisk_nfc_modules/
```

### Paso 3: Instalar Módulos

```bash
# Instalación automática
./nfc_module_installer.sh

# O instalación manual:
adb push magisk_nfc_modules/*.zip /sdcard/Download/
adb shell su -c "magisk --install-module /sdcard/Download/LSPosed-*.zip"
adb reboot
```

### Paso 4: Configurar LSPosed

1. Después del reinicio, abre **LSPosed Manager**
2. Ve a `Módulos`
3. Activa los módulos instalados (.apk)
4. Selecciona `NFC Gate` en el ámbito de cada módulo
5. Reinicia nuevamente

### Paso 5: Configurar Shamiko (Hide Root)

```bash
# Habilitar Zygisk en Magisk
adb shell su -c "magisk --enable-zygisk"
adb reboot

# Después del reinicio, Shamiko ocultará root automáticamente
```

---

## 🔧 Módulos Esenciales

### Instalación Recomendada (en orden)

1. **LSPosed Framework** ⭐ OBLIGATORIO
   - Framework base para módulos Xposed
   - Instalar PRIMERO antes que cualquier otro módulo Xposed

2. **Shamiko** ⭐ IMPORTANTE
   - Oculta root de apps bancarias y NFC Gate
   - Requiere Zygisk habilitado

3. **MagiskHide Props Config**
   - Oculta propiedades del sistema
   - Evita detección de root

4. **Magisk Enable MIFARE Classic**
   - Habilita soporte para tarjetas MIFARE Classic
   - Esencial para emulación de tarjetas antiguas

5. **XPrivacyLua**
   - Control granular de permisos
   - Protege privacidad de NFC Gate

---

## 📊 Módulos por Categoría

### 🔐 Seguridad y Privacidad
- **Shamiko** - Hide root
- **XPrivacyLua** - Control de permisos
- **AppOpsX** - Gestión avanzada de permisos
- **MagiskHide Props Config** - Ocultar propiedades

### 📡 NFC Específicos
- **Magisk Enable MIFARE Classic** - Soporte MIFARE
- **Minimal NXP NFC Framework** - Framework NXP
- **PME NFC Fix** - Fix para dispositivos PME
- **Magisk Silencer NFC** - Silenciar notificaciones NFC

### 🔓 SSL/TLS Bypass
- **JustTrustMe** - Bypass SSL pinning
- **Trust Me Already** - Bypass certificados SSL

### 🛠️ Debugging y Análisis
- **XLogger** - Logger para debugging
- **Inspeckage** - Análisis dinámico de apps

### ⚡ Optimización
- **NeoZygisk** - Alternativa moderna a Zygisk
- **Quick Charge Persist** - Optimización de carga

---

## 🐛 Solución de Problemas

### Problema: "No se detectó dispositivo Android"

```bash
# Verificar que ADB esté instalado
adb version

# Reiniciar servidor ADB
adb kill-server
adb start-server

# Verificar conexión
adb devices

# Si no aparece, revoca autorizaciones USB en el dispositivo
# Ajustes → Opciones de desarrollador → Revocar autorizaciones USB
```

### Problema: "No se detectó acceso root"

```bash
# Verificar que Magisk esté instalado
adb shell su -c "magisk -v"

# Si no funciona, abre Magisk Manager en el dispositivo
# y verifica que el root esté habilitado
```

### Problema: "Error al instalar módulo"

```bash
# Verificar espacio disponible
adb shell df -h /data

# Verificar versión de Magisk
adb shell su -c "magisk -v"

# Magisk debe ser versión 24.0 o superior
# Actualiza Magisk si es necesario
```

### Problema: "Módulo instalado pero no funciona"

1. Verifica que el módulo esté habilitado:
   ```bash
   adb shell su -c "magisk --list"
   ```

2. Reinicia el dispositivo:
   ```bash
   adb reboot
   ```

3. Para módulos Xposed, verifica en LSPosed Manager:
   - Módulo activado ✓
   - NFC Gate en el ámbito ✓
   - Reiniciado después de activar ✓

### Problema: "Bootloop después de instalar módulo"

1. **Modo Seguro de Magisk:**
   - Apaga el dispositivo
   - Enciende y mantén presionado `Volumen Abajo` durante el arranque
   - Magisk deshabilitará todos los módulos

2. **Desinstalar módulo problemático:**
   ```bash
   adb shell su -c "magisk --remove-module [nombre_modulo]"
   adb reboot
   ```

3. **Último recurso - Desinstalar Magisk:**
   - Flashea el `uninstaller.zip` de Magisk desde recovery

---

## 📚 Recursos Adicionales

### Documentación Oficial

- **Magisk:** https://topjohnwu.github.io/Magisk/
- **LSPosed:** https://github.com/LSPosed/LSPosed
- **NFC Gate:** https://github.com/nfcgate/nfcgate

### Comunidades y Foros

- **XDA Developers:** https://forum.xda-developers.com/
- **Reddit r/Magisk:** https://reddit.com/r/Magisk
- **Reddit r/Android:** https://reddit.com/r/Android

### Repositorios de Módulos

- **Magisk Modules Repo:** https://github.com/Magisk-Modules-Repo
- **Xposed Modules Repo:** https://github.com/Xposed-Modules-Repo
- **F-Droid:** https://f-droid.org/

---

## ⚠️ Advertencias Importantes

### Seguridad

- ✅ **SIEMPRE** haz un backup completo antes de instalar módulos
- ✅ **SOLO** descarga módulos de fuentes confiables (GitHub oficial, F-Droid)
- ✅ **VERIFICA** la firma y checksums de los archivos descargados
- ❌ **NUNCA** instales módulos de fuentes desconocidas
- ❌ **NUNCA** instales múltiples módulos a la vez sin probar

### Legalidad

- ⚠️ La emulación de tarjetas NFC puede ser **ilegal** en tu jurisdicción
- ⚠️ Usar NFC Gate para clonar tarjetas sin autorización es **ilegal**
- ⚠️ Solo usa estas herramientas para **propósitos educativos y legales**
- ⚠️ El autor no se responsabiliza por el **uso indebido** de estas herramientas

### Compatibilidad

- Algunos módulos pueden **no ser compatibles** entre sí
- Verifica la **compatibilidad con tu versión de Android**
- Lee la **documentación de cada módulo** antes de instalar
- Algunos dispositivos pueden tener **restricciones de hardware**

---

## 🤝 Contribuciones

Si encuentras módulos adicionales útiles para NFC Gate, por favor:

1. Verifica que el módulo sea de una fuente confiable
2. Prueba el módulo en tu dispositivo
3. Documenta su funcionalidad y compatibilidad
4. Comparte el enlace y descripción

---

## 📝 Changelog

### Versión 1.0 (2025-11-03)
- ✅ Scripts iniciales de búsqueda y descarga
- ✅ Instalador automático vía ADB
- ✅ Búsqueda avanzada con Python
- ✅ Documentación completa
- ✅ Lista de 20+ módulos verificados

---

## 📄 Licencia

Este proyecto es de código abierto y se proporciona "tal cual" sin garantías.
Los módulos individuales tienen sus propias licencias - revisa cada repositorio.

---

## 👤 Autor

Herramientas creadas para optimizar NFC Gate en dispositivos Android rooteados.

**Contacto:** Abre un issue en el repositorio para preguntas o sugerencias.

---

## 🙏 Agradecimientos

- **Magisk Team** - Por el framework de módulos
- **LSPosed Team** - Por el framework Xposed moderno
- **NFC Gate Developers** - Por la aplicación NFC Gate
- **Comunidad XDA** - Por compartir conocimiento y módulos
- **Todos los desarrolladores** de los módulos listados

---

**¡Disfruta optimizando NFC Gate! 🚀**
