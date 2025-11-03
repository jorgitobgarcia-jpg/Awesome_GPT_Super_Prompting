# Módulos Magisk y Xposed para Optimización de NFC Gate

## COMANDOS DE INSTALACIÓN

### Para Módulos Magisk (archivo .zip):
```bash
# Método 1: Vía Magisk Manager (Recomendado)
# 1. Abre Magisk Manager
# 2. Toca en "Módulos" en el menú inferior
# 3. Toca el ícono "+" o "Instalar desde almacenamiento"
# 4. Selecciona el archivo .zip descargado
# 5. Reinicia el dispositivo

# Método 2: Vía ADB (Advanced)
adb push modulo.zip /sdcard/Download/
adb shell su -c "magisk --install-module /sdcard/Download/modulo.zip"
adb reboot
```

### Para Módulos LSPosed/Xposed (archivo .apk):
```bash
# Método 1: Instalación manual
# 1. Instala el APK normalmente
# 2. Abre LSPosed Manager
# 3. Ve a "Módulos" y activa el módulo instalado
# 4. Configura el alcance (scope) de apps donde quieres que funcione
# 5. Reinicia el dispositivo

# Método 2: Vía ADB
adb install -r modulo.apk
# Luego activa en LSPosed Manager y reinicia
```

---

## 1. MÓDULOS FRAMEWORK ESENCIALES

### LSPosed Framework (REQUERIDO para módulos Xposed)
**Versión**: v1.9.2 (Octubre 2024)
**Descripción**: Framework moderno basado en Xposed para Android 8.1-15
**Requisitos**: Magisk 24.0+, Zygisk habilitado

**Enlaces de descarga**:
```
https://github.com/LSPosed/LSPosed/releases/download/v1.9.2/LSPosed-v1.9.2-7024-zygisk-release.zip
```

**Instalación**:
```bash
# Habilita Zygisk en Magisk primero
# Magisk Manager > Ajustes > Habilitar Zygisk > Reiniciar

# Instala LSPosed como módulo Magisk
adb push LSPosed-v1.9.2-7024-zygisk-release.zip /sdcard/Download/
# Luego instala desde Magisk Manager
```

---

### Shamiko (Ocultar Root)
**Versión**: v1.2.5
**Descripción**: Módulo Zygisk para ocultar root de apps NFC/bancarias
**Por qué lo necesitas**: Permite usar NFC Gate junto a Google Pay y apps bancarias

**Enlaces de descarga**:
```
https://github.com/LSPosed/LSPosed.github.io/releases/download/shamiko-v1.2.5/Shamiko-v1.2.5-414-release.zip
```

**Instalación**:
```bash
# Requiere Zygisk habilitado
# Instala como módulo Magisk normalmente
# Configura DenyList en Magisk:
# Magisk > Ajustes > Habilitar "Enforce DenyList"
# Magisk > Configurar DenyList > Selecciona apps NFC/bancarias
```

---

### NeoZygisk (Alternativa a Zygisk oficial)
**Versión**: v2.2
**Descripción**: Implementación alternativa de Zygisk con mejor compatibilidad LSPosed
**Útil si**: Tienes problemas con Zygisk nativo de Magisk

**Enlaces de descarga**:
```
# Release version (recomendado)
https://github.com/JingMatrix/NeoZygisk/releases/download/v2.2/NeoZygisk-v2.2-266-release.zip

# Debug version (para troubleshooting)
https://github.com/JingMatrix/NeoZygisk/releases/download/v2.2/NeoZygisk-v2.2-266-debug.zip
```

---

## 2. MÓDULOS MAGISK PARA NFC

### Play Integrity Fix (CRÍTICO)
**Versión**: Actualizado 2025
**Descripción**: Pasa verificaciones de Play Integrity para apps NFC/bancarias
**Por qué lo necesitas**: Apps como Google Pay requieren pasar estas verificaciones

**Enlaces de descarga**:
```
https://github.com/KOWX712/PlayIntegrityFix/releases/latest
```

**Configuración**:
```bash
# 1. Instala Shamiko primero
# 2. Instala Play Integrity Fix
# 3. Configura DenyList en Magisk para apps bancarias
# 4. Verifica con "Play Integrity API Checker" de Play Store
```

---

### NFC Screen Off
**Versión**: v0.3.3
**Descripción**: Lee tags NFC con pantalla apagada y desactiva sonido NFC
**Por qué lo necesitas**: Mejor experiencia con NFC Gate, escaneo más rápido

**Enlaces de descarga**:
```
# Versión original
https://github.com/Magisk-Modules-Repo/NfcScreenOff/releases/latest

# Versión mejorada por Jon8RFC (Android 10-14)
https://xdaforums.com/t/module-nfc-screen-off-jon8rfc.4667435/
```

**Nota**: Android 15 aún no soportado completamente

---

### Minimal NXP NFC Framework
**Versión**: Alpha (Junio 2024)
**Descripción**: Framework mínimo NFC para controladores NXP (Samsung, etc.)
**Por qué lo necesitas**: Mejora compatibilidad NFC en dispositivos Samsung y similares

**Enlaces de descarga**:
```
https://github.com/k0mraid3/Magisk-Module-Minimal-NXP-NFC-Framework/releases/tag/alpha
```

**Compatible con**: Galaxy S21/S22/S23 series, OnePlus con NXP

---

### PME NFC Fix (Dispositivos específicos)
**Versión**: Latest
**Descripción**: Fix para NFC en dispositivos PME
**Repositorio**: https://github.com/tabp0le/pme-nfc-fix-magisk

**Descarga manual**:
```bash
git clone https://github.com/tabp0le/pme-nfc-fix-magisk.git
cd pme-nfc-fix-magisk
# Instala pme-nfc-fix-magisk.zip desde Magisk Manager
```

---

### MagiskHide Props Config (LEGACY - Alternativa moderna abajo)
**Estado**: Descontinuado
**Alternativa moderna**: Usar Play Integrity Fix + Shamiko

**Si aún quieres usarlo**:
```
https://github.com/Magisk-Modules-Repo/MagiskHidePropsConf/releases/tag/v6.1.2
```

---

## 3. MÓDULOS XPOSED/LSPOSED PARA NFC AVANZADO

### XLogger (Logging avanzado)
**Versión**: v0.7.1
**Descripción**: Logger avanzado para debugging de apps NFC
**Por qué lo necesitas**: Ver exactamente qué hace NFC Gate internamente

**Enlaces de descarga**:
```
https://github.com/Xposed-Modules-Repo/com.luigivampa92.xlogger/releases/download/2-0.7.1/com.luigivampa92.xlogger_0.7.1_release_20032023_1720.apk
```

**Instalación**:
```bash
adb install com.luigivampa92.xlogger_0.7.1_release_20032023_1720.apk
# Activa en LSPosed Manager > Módulos > XLogger
# Scope: Selecciona NFC Gate y apps NFC
```

---

### TrustMeAlready (Bypass SSL Pinning)
**Versión**: Latest
**Descripción**: Desactiva verificación SSL system-wide o por app
**Por qué lo necesitas**: Interceptar comunicaciones NFC con back-end, análisis de tráfico

**Enlaces de descarga**:
```
https://github.com/ViRb3/TrustMeAlready/releases/latest
```

**Repositorios**:
- LSPosed: https://modules.lsposed.org/module/com.virb3.trustmealready
- Xposed: https://repo.xposed.info/module/com.virb3.trustmealready

**Configuración LSPosed**:
```
1. Instala APK
2. LSPosed Manager > Módulos > Activa TrustMeAlready
3. Scope > Selecciona apps NFC/navegadores
4. Reinicia
```

---

### JustTrustMe (SSL Pinning Bypass alternativo)
**Versión**: Latest
**Descripción**: Deshabilita certificate pinning para auditoría
**Similar a**: TrustMeAlready pero más agresivo

**Enlaces de descarga**:
```
https://github.com/Fuzion24/JustTrustMe/releases/latest
```

**Nota**: Usa TrustMeAlready O JustTrustMe, no ambos

---

### XPrivacyLua (Control de permisos granular)
**Versión**: 1.30
**Descripción**: Gestión avanzada de permisos por app
**Por qué lo necesitas**: Controla exactamente qué permisos tiene NFC Gate

**Enlaces de descarga**:
```
# LSPosed Repository
https://modules.lsposed.org/module/eu.faircode.xlua/

# Xposed Repository
https://repo.xposed.info/module/eu.faircode.xlua

# GitHub Releases
https://github.com/M66B/XPrivacyLua/releases/latest
```

**Configuración**:
```
1. Instala APK
2. Activa en LSPosed con scope en NFC Gate
3. Abre XPrivacyLua > Selecciona NFC Gate
4. Configura permisos NFC, ubicación, almacenamiento
```

**Nota**: Proyecto descontinuado pero funciona hasta Android 13

---

### AppOpsX (Gestión permisos avanzada)
**Versión**: Latest
**Descripción**: Restaura funcionalidad App Ops de Android 4.4.2+
**Por qué lo necesitas**: Control detallado de acceso a datos NFC

**Enlaces de descarga**:
```
# Xposed Repository
https://repo.xposed.info/module/at.jclehner.appopsxposed

# LSPosed Repository
https://modules.lsposed.org/
```

**También funciona**: Como app de sistema sin Xposed

---

### StorageIsolation (Aislar almacenamiento)
**Versión**: v7.0.0+
**Descripción**: Aísla almacenamiento de apps para evitar desorden
**Por qué lo necesitas**: Mantener datos de NFC Gate organizados y seguros

**Enlaces de descarga**:
```
# App principal
https://sr.rikka.app/download/

# Módulo enhancement (Magisk + Zygisk)
https://github.com/Magisk-Modules-Repo/riru_storage_redirect/releases/latest

# GitHub Assets
https://github.com/RikkaApps/StorageRedirect-assets/releases
```

**Requisitos**:
- App StorageIsolation instalada
- Módulo enhancement para modo mejorado
- Zygisk habilitado en Magisk

---

### Inspeckage (Análisis dinámico)
**Versión**: Latest
**Descripción**: Análisis dinámico de apps con 30+ hooks
**Por qué lo necesitas**: Entender cómo NFC Gate procesa datos en runtime

**Enlaces de descarga**:
```
# Xposed Repository
http://repo.xposed.info/module/mobi.acpm.inspeckage

# Google Play
https://play.google.com/store/apps/details?id=mobi.acpm.inspeckage

# GitHub
https://github.com/ac-pm/Inspeckage/releases/latest
```

**Uso**:
```
1. Instala APK y activa en LSPosed
2. Scope: Solo NFC Gate
3. Abre Inspeckage app > Inicia servidor HTTP
4. Conecta vía navegador web a http://localhost:8008
5. Analiza llamadas API, intents, NFC data en tiempo real
```

---

### FakeLocation / GPS Setter (GPS falso)
**Descripción**: Spoof de ubicación para testing NFC geolocalizado
**Por qué lo necesitas**: Testear NFC Gate con ubicaciones específicas

**Opciones**:

#### GPS Setter (Recomendado)
```
# LSPosed Repository
https://modules.lsposed.org/module/com.android1500.gpssetter/

# GitHub
https://github.com/Android1500/GpsSetter/releases/latest
```
- Soporta Android 8.1-12+
- No requiere "mock location"
- Indetectable

#### XposedFakeLocation (Alternativa moderna)
```
https://github.com/noobexon1/XposedFakeLocation/releases/latest
```
- Material Design 3
- Control por app
- Randomización de coordenadas

**Configuración**:
```
1. Instala APK preferido
2. LSPosed > Módulos > Activa
3. Scope: System UI + apps que usen ubicación
4. Abre app > Establece coordenadas fake
5. Reinicia
```

---

## 4. MÓDULOS COMPLEMENTARIOS

### Xposed Edge Pro (Gestos desde bordes)
**Versión**: 8.0.1
**Descripción**: Activar NFC Gate rápidamente con gestos
**Útil para**: Acceso rápido a funciones NFC

**Enlaces de descarga**:
```
# Archive.org
https://archive.org/details/xposed-edge-pro-v-8.0.1.apk

# APKMirror (Versión gratuita)
https://www.apkmirror.com/apk/jozein/xposed-edge/xposed-edge-8-0-1-release/

# Xposed Repository
https://repo.xposed.info/module/com.jozein.xedge
```

**Nota**: Compatibilidad limitada en Android 9+

---

### NFC Tools (Complementario - No es módulo)
**Versión**: v3.2
**Descripción**: App para dump/lectura de tarjetas NFC antes de emular
**Por qué lo necesitas**: Prepara datos para emulación en NFC Gate

**Enlaces de descarga**:
```
# F-Droid (Open Source)
https://f-droid.org/packages/com.wakdev.wdnfc/

# Play Store
https://play.google.com/store/apps/details?id=com.wakdev.wdnfc
```

**Uso con root**:
```bash
# Con permisos root puedes hacer dumps avanzados
# Requiere NFC habilitado en sistema
```

---

## 5. MÓDULOS ADICIONALES QUE PROPORCIONASTE

### Kali NetHunter para KSU
**Descripción**: Kali Linux minimal para KernelSU
**Enlace**:
```
https://github.com/shakir2117/Nethunter_4_KSU/releases/download/v1.0/kalifs-minimal-arm64-KSU.zip
```

**Uso**: Herramientas de pentesting NFC desde terminal

---

### Poco X3 Game Module
**Descripción**: Módulo de optimización para Poco X3
**Enlace**:
```
https://github.com/mushonnip/pocox3gamemodule/releases/latest
```

**Relevancia NFC**: Optimización general que puede mejorar rendimiento

---

### Quick Charge Persist Module
**Descripción**: Módulo para carga rápida persistente
**Enlace**:
```
https://github.com/HDevices/Quick-Charge-Persist-Module/releases/latest
```

**Relevancia NFC**: Mantiene carga durante sesiones largas de testing NFC

---

### Enable MIFARE Classic
**Descripción**: Habilita soporte MIFARE Classic en dispositivos Android
**Enlace**:
```
https://github.com/theAkito/magisk-enable-mifare-classic/releases/latest
```

**Por qué lo necesitas**: CRÍTICO para NFC Gate - muchas tarjetas usan MIFARE Classic

---

### Magisk Silencer NFC
**Descripción**: Silencia sonidos NFC
**Enlace**:
```
https://github.com/f4bio/magisk-silencer-nfc/releases/latest
```

**Alternativa a**: NFC Screen Off (solo para silenciar)

---

## 6. MÓDULOS NFC ESPECIALIZADOS ADICIONALES (Encontrados)

### NFC Card-Emulation Catch-All Routing (Xposed)
**Descripción**: Permite routing "catch-all" para Host Card Emulation
**Por qué lo necesitas**: NFC Gate puede capturar TODOS los AIDs (Application IDs)

**Enlaces**:
```
# Xposed Repository
https://repo.xposed.info/module/at.zweng.xposed.modifyaidrouting

# GitHub (Versión actualizada)
https://github.com/Camerash/XposedModifyAidRouting_New/releases/latest
```

**Configuración**:
```
1. Instala APK y activa en LSPosed
2. Scope: System + NFC Gate
3. Permite capturar todas las transacciones NFC-HCE
4. Reinicia
```

---

## 7. ORDEN DE INSTALACIÓN RECOMENDADO

```bash
# PASO 1: Framework Base
1. Magisk (ya instalado)
2. Habilitar Zygisk en Magisk
3. LSPosed Framework
4. Reiniciar

# PASO 2: Protección Root
5. Shamiko
6. Play Integrity Fix
7. Configurar DenyList
8. Reiniciar

# PASO 3: Módulos NFC Core
9. NFC Screen Off
10. Minimal NXP NFC Framework (si tienes NXP chip)
11. Enable MIFARE Classic (IMPORTANTE)
12. Reiniciar

# PASO 4: Módulos Xposed para NFC
13. TrustMeAlready o JustTrustMe
14. Inspeckage
15. XLogger
16. NFC Card-Emulation Catch-All Routing
17. Configurar scope en LSPosed
18. Reiniciar

# PASO 5: Módulos Opcionales
19. XPrivacyLua / AppOpsX
20. StorageIsolation
21. GPS Setter / FakeLocation
22. Xposed Edge Pro
23. Reiniciar

# PASO 6: Apps Complementarias
24. NFC Tools (F-Droid)
25. Play Integrity API Checker (verificar)
```

---

## 8. VERIFICACIÓN POST-INSTALACIÓN

### Verificar LSPosed
```bash
# Abre LSPosed Manager
# Ve a "Logs" y verifica que no haya errores
# Modules > Verifica que todos estén activos (checkmark verde)
```

### Verificar Play Integrity
```bash
# Instala "Play Integrity API Checker" de Play Store
# Abre y verifica:
# - MEETS_BASIC_INTEGRITY: ✓
# - MEETS_DEVICE_INTEGRITY: ✓ (puede fallar si bootloader desbloqueado)
```

### Verificar NFC
```bash
# Settings > Connected devices > Connection preferences > NFC
# Verifica que NFC esté habilitado

# Prueba con NFC Tools:
# Abre NFC Tools > Scan tag
# Acerca una tarjeta NFC
# Debe leer exitosamente
```

### Verificar NFC Gate
```bash
# Abre NFC Gate
# Ve a Settings > Check status
# Verifica:
# - Xposed hooks: Active
# - NFC chip: Detected (debe mostrar tu chip)
# - HCE: Available
```

---

## 9. SOLUCIÓN DE PROBLEMAS

### NFC Gate no detecta Xposed
```bash
# Verifica LSPosed Manager > Modules > NFC Gate en scope
# LSPosed > Logs > Busca errores de NFC Gate
# Reinstala NFC Gate después de activar en LSPosed
# Reinicia
```

### Apps bancarias detectan root
```bash
# Magisk > Settings > Habilitar "Zygisk"
# Magisk > Settings > Habilitar "Enforce DenyList"
# Magisk > Configure DenyList > Selecciona apps bancarias
# Asegúrate que Shamiko esté instalado y activo
# Verifica Play Integrity Fix
# Limpia datos de app bancaria y reinicia
```

### NFC no funciona después de instalar módulos
```bash
# Desactiva módulos uno por uno:
# Magisk > Modules > Desmarca módulos NFC
# Reinicia después de cada cambio
# Identifica módulo conflictivo
# Reporta en XDA/GitHub del módulo
```

### LSPosed no funciona
```bash
# Verifica Zygisk: Magisk > Settings > Zygisk debe estar ON
# Reinstala LSPosed
# Prueba NeoZygisk como alternativa
# Verifica logs: adb logcat | grep LSPosed
```

---

## 10. COMANDOS ADB ÚTILES

### Verificar módulos Magisk instalados
```bash
adb shell su -c "ls /data/adb/modules"
```

### Verificar LSPosed activo
```bash
adb shell su -c "ls /data/adb/lspd"
```

### Ver logs de NFC
```bash
adb logcat | grep -i nfc
```

### Forzar parada de NFC Gate
```bash
adb shell am force-stop de.tu_darmstadt.seemoo.nfcgate
```

### Ver permisos de NFC Gate
```bash
adb shell dumpsys package de.tu_darmstadt.seemoo.nfcgate | grep permission
```

### Backup de configuración NFC Gate
```bash
adb pull /sdcard/Android/data/de.tu_darmstadt.seemoo.nfcgate ~/nfcgate_backup/
```

---

## 11. RECURSOS ADICIONALES

### Foros y Comunidades
- XDA NFC Forum: https://xdaforums.com/tags/nfc/
- r/Magisk: https://reddit.com/r/Magisk
- r/Xposed: https://reddit.com/r/xposed
- NFC Gate GitHub Issues: https://github.com/nfcgate/nfcgate/issues

### Documentación
- NFC Gate Docs: https://github.com/nfcgate/nfcgate/wiki
- LSPosed Docs: https://lsposed.org/
- Magisk Docs: https://topjohnwu.github.io/Magisk/

### Verificación de módulos
- Magisk Module Repository: https://magiskmodule.gitlab.io/
- LSPosed Module Repository: https://modules.lsposed.org/
- Xposed Module Repository: https://repo.xposed.info/

---

## 12. NOTAS DE SEGURIDAD

⚠️ **ADVERTENCIAS IMPORTANTES**:

1. **Uso Autorizado**: NFC Gate es para investigación de seguridad. Solo úsalo en:
   - Dispositivos propios
   - Entornos de pentesting autorizados
   - Investigación académica
   - CTF competitions

2. **Bypass SSL**: TrustMeAlready/JustTrustMe son para auditoría. No uses en apps de terceros sin permiso.

3. **Root Detection**: Ocultar root es legítimo para apps propias, pero puede violar TOS de algunas apps.

4. **Backup**: Siempre haz backup antes de instalar módulos:
   ```bash
   # Backup completo con ADB
   adb backup -all -apk -shared -system
   ```

5. **SafetyNet/Play Integrity**: Algunos módulos pueden hacer que falles estas verificaciones.

---

## 13. COMPATIBILIDAD POR DISPOSITIVO

### Chipsets NFC Soportados
- **NXP PN547/PN548/PN551/PN553/PN557**: Samsung Galaxy S/Note series, OnePlus
- **NXP PN80T/PN81A**: Huawei, Honor
- **Broadcom BCM20793/BCM2079X**: Google Pixel (antiguos), algunos LG
- **Qualcomm NFC**: Xiaomi, algunos Motorola

### Verificar tu chip NFC
```bash
adb shell su -c "cat /proc/nfc/dev"
# o
adb shell su -c "dmesg | grep -i nfc"
```

---

## RESUMEN DE ENLACES CRÍTICOS

```
# Framework
LSPosed: github.com/LSPosed/LSPosed/releases
Shamiko: github.com/LSPosed/LSPosed.github.io/releases
NeoZygisk: github.com/JingMatrix/NeoZygisk/releases

# NFC Core
Play Integrity Fix: github.com/KOWX712/PlayIntegrityFix/releases
NFC Screen Off: github.com/Magisk-Modules-Repo/NfcScreenOff/releases
Minimal NXP NFC: github.com/k0mraid3/Magisk-Module-Minimal-NXP-NFC-Framework
Enable MIFARE: github.com/theAkito/magisk-enable-mifare-classic

# Xposed NFC
TrustMeAlready: github.com/ViRb3/TrustMeAlready/releases
Inspeckage: github.com/ac-pm/Inspeckage/releases
XLogger: github.com/Xposed-Modules-Repo/com.luigivampa92.xlogger
AID Routing: github.com/Camerash/XposedModifyAidRouting_New

# Extras
GPS Setter: github.com/Android1500/GpsSetter/releases
StorageIsolation: sr.rikka.app/download/
XPrivacyLua: github.com/M66B/XPrivacyLua/releases
```

---

**ACTUALIZADO**: 2025-11-03
**Compatibilidad**: Android 8.1 - 15
**Magisk**: 24.0+
**LSPosed**: 1.9.2+

¡Disfruta optimizando NFC Gate al 100%! 🚀
