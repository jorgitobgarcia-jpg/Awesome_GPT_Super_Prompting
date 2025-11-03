# 🚀 Inicio Rápido - Módulos NFC Gate

## ⚡ 3 Pasos para Empezar

### 1️⃣ Descargar Módulos
```bash
./download_all_modules.sh
```

### 2️⃣ Conectar Dispositivo
```bash
# Habilita "Depuración USB" en tu Android
adb devices
```

### 3️⃣ Instalar
```bash
./nfc_module_installer.sh
```

---

## 📦 Archivos Creados

| Archivo | Descripción |
|---------|-------------|
| **`download_all_modules.sh`** | ⬇️ Descarga automática de todos los módulos |
| **`magisk_nfc_module_finder.sh`** | 🔍 Busca y descarga módulos selectivamente |
| **`nfc_module_installer.sh`** | 📲 Instala módulos en el dispositivo vía ADB |
| **`search_nfc_modules.py`** | 🐍 Búsqueda avanzada con Python + GitHub API |
| **`ENLACES_DESCARGA_NFC.txt`** | 📋 Lista completa de enlaces directos |
| **`README_NFC_MODULES.md`** | 📖 Documentación completa y detallada |
| **`COMANDOS_RAPIDOS.txt`** | ⚡ Referencia rápida de comandos |

---

## 🎯 Módulos Esenciales

### ⭐ Obligatorios
1. **LSPosed Framework** - Base para módulos Xposed
2. **Shamiko** - Oculta root (requiere Zygisk)

### 📡 Para NFC
3. **Magisk Enable MIFARE Classic** - Soporte tarjetas MIFARE
4. **Minimal NXP NFC Framework** - Framework NXP

### 🔐 Seguridad
5. **XPrivacyLua** - Control de permisos
6. **MagiskHide Props Config** - Ocultar propiedades

---

## 📋 Requisitos

### En tu PC
- ✅ Linux/macOS/WSL
- ✅ ADB instalado
- ✅ curl/wget

```bash
# Ubuntu/Debian
sudo apt install adb curl git

# macOS
brew install android-platform-tools
```

### En tu Android
- ✅ Android 8.0+
- ✅ Root con Magisk 24.0+
- ✅ Depuración USB habilitada
- ✅ 500 MB libres

---

## 🔗 Enlaces Directos Verificados

### Módulos Magisk (.zip)

```bash
# LSPosed Framework
https://github.com/LSPosed/LSPosed/releases/download/v1.9.2/LSPosed-v1.9.2-7024-zygisk-release.zip

# Shamiko (Hide Root)
https://github.com/LSPosed/LSPosed.github.io/releases/download/shamiko-366/Shamiko-v0.7.4-366-release.zip

# NeoZygisk
https://github.com/JingMatrix/NeoZygisk/releases/download/v2.2/NeoZygisk-v2.2-266-release.zip

# MagiskHide Props Config
https://github.com/Didgeridoohan/MagiskHidePropsConf/releases/download/v6.1.2/MagiskHidePropsConf_v6.1.2.zip
```

### Módulos Xposed (.apk)

```bash
# XPrivacyLua
https://github.com/M66B/XPrivacyLua/releases/download/1.32/XPrivacyLua-1.32-release.apk

# XLogger
https://github.com/Xposed-Modules-Repo/com.luigivampa92.xlogger/releases/download/2-0.7.1/com.luigivampa92.xlogger_0.7.1_release_20032023_1720.apk

# AppOpsX
https://github.com/8enet/AppOpsX/releases/download/v1.8.0/AppOpsX-v1.8.0.apk
```

### Módulos NFC Específicos

```bash
# Nethunter for KSU
https://github.com/shakir2117/Nethunter_4_KSU/releases/download/v1.0/kalifs-minimal-arm64-KSU.zip

# NFC Tools (F-Droid)
https://f-droid.org/repo/com.wakdev.wdnfc_32.apk
```

---

## 🛠️ Instalación Manual

Si prefieres instalar manualmente:

```bash
# 1. Descargar módulo
curl -L -o LSPosed.zip "https://github.com/LSPosed/LSPosed/releases/download/v1.9.2/LSPosed-v1.9.2-7024-zygisk-release.zip"

# 2. Copiar al dispositivo
adb push LSPosed.zip /sdcard/Download/

# 3. Instalar con Magisk
adb shell su -c "magisk --install-module /sdcard/Download/LSPosed.zip"

# 4. Reiniciar
adb reboot
```

---

## 📖 Orden de Instalación

```bash
# 1. LSPosed Framework (PRIMERO)
adb shell su -c "magisk --install-module /sdcard/Download/LSPosed-*.zip"
adb reboot

# 2. Habilitar Zygisk
adb shell su -c "magisk --enable-zygisk"
adb reboot

# 3. Shamiko (Hide Root)
adb shell su -c "magisk --install-module /sdcard/Download/Shamiko-*.zip"
adb reboot

# 4. Módulos NFC
adb shell su -c "magisk --install-module /sdcard/Download/magisk-enable-mifare-classic.zip"
adb reboot

# 5. Módulos Xposed (.apk)
adb install XPrivacyLua-*.apk
# Activar en LSPosed Manager → Reiniciar
```

---

## 🔍 Verificación

```bash
# Verificar conexión
adb devices

# Verificar root
adb shell su -c "id"

# Verificar Magisk
adb shell su -c "magisk -v"

# Listar módulos instalados
adb shell su -c "magisk --list"
```

---

## ⚠️ Importante

- ✅ **Haz backup** antes de instalar
- ✅ **Instala de uno en uno** y reinicia
- ✅ **Lee la documentación** de cada módulo
- ❌ **No instales** múltiples módulos a la vez
- ❌ **No uses** para propósitos ilegales

---

## 🐛 Problemas Comunes

### "No se detectó dispositivo"
```bash
adb kill-server
adb start-server
adb devices
```

### "No se detectó root"
```bash
# Abre Magisk Manager en el dispositivo
# Verifica que root esté habilitado
```

### "Bootloop después de instalar"
```bash
# Modo seguro: Apaga y enciende manteniendo Volumen Abajo
# O desinstala el módulo:
adb shell su -c "magisk --remove-module [nombre_modulo]"
```

---

## 📚 Más Información

- **Documentación completa:** `README_NFC_MODULES.md`
- **Lista de enlaces:** `ENLACES_DESCARGA_NFC.txt`
- **Comandos rápidos:** `COMANDOS_RAPIDOS.txt`

---

## 🤝 Recursos

- **Magisk:** https://github.com/topjohnwu/Magisk
- **LSPosed:** https://github.com/LSPosed/LSPosed
- **NFC Gate:** https://github.com/nfcgate/nfcgate
- **XDA Forums:** https://forum.xda-developers.com/

---

**¡Listo para optimizar NFC Gate! 🎉**

```bash
# Comando todo-en-uno
./download_all_modules.sh && ./nfc_module_installer.sh
```
