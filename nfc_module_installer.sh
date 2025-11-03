#!/bin/bash
# NFC Module Installer - Instalador automático para dispositivo Android
# Instala módulos de Magisk para optimizar NFC Gate

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║        NFC Module Installer for Android via ADB            ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Verificar conexión ADB
echo -e "${YELLOW}[*] Verificando conexión ADB...${NC}"
if ! adb devices | grep -q "device$"; then
    echo -e "${RED}[✗] No se detectó dispositivo Android${NC}"
    echo -e "${YELLOW}[!] Asegúrate de:${NC}"
    echo "  1. Habilitar 'Depuración USB' en Opciones de Desarrollador"
    echo "  2. Conectar el dispositivo por USB"
    echo "  3. Autorizar la conexión ADB en el dispositivo"
    exit 1
fi

echo -e "${GREEN}[✓] Dispositivo conectado${NC}"
DEVICE=$(adb devices | grep "device$" | awk '{print $1}')
echo -e "${BLUE}[i] ID del dispositivo: ${DEVICE}${NC}"
echo ""

# Verificar root
echo -e "${YELLOW}[*] Verificando acceso root...${NC}"
if ! adb shell su -c "id" 2>/dev/null | grep -q "uid=0"; then
    echo -e "${RED}[✗] No se detectó acceso root${NC}"
    echo -e "${YELLOW}[!] Este script requiere un dispositivo rooteado con Magisk${NC}"
    exit 1
fi
echo -e "${GREEN}[✓] Acceso root confirmado${NC}"
echo ""

# Verificar Magisk
echo -e "${YELLOW}[*] Verificando instalación de Magisk...${NC}"
MAGISK_VERSION=$(adb shell su -c "magisk -v" 2>/dev/null || echo "")
if [ -z "$MAGISK_VERSION" ]; then
    echo -e "${RED}[✗] Magisk no está instalado${NC}"
    exit 1
fi
echo -e "${GREEN}[✓] Magisk instalado: ${MAGISK_VERSION}${NC}"
echo ""

# Crear directorio temporal en el dispositivo
TEMP_DIR="/sdcard/NFC_Modules_Temp"
echo -e "${YELLOW}[*] Creando directorio temporal: ${TEMP_DIR}${NC}"
adb shell mkdir -p "$TEMP_DIR"
echo ""

# Función para instalar módulo Magisk
install_magisk_module() {
    local module_path=$1
    local module_name=$(basename "$module_path")
    
    echo -e "${BLUE}[→] Instalando: ${module_name}${NC}"
    
    # Copiar al dispositivo
    if ! adb push "$module_path" "$TEMP_DIR/$module_name" 2>/dev/null; then
        echo -e "${RED}[✗] Error al copiar módulo${NC}"
        return 1
    fi
    
    # Instalar con Magisk
    if adb shell su -c "magisk --install-module $TEMP_DIR/$module_name" 2>/dev/null; then
        echo -e "${GREEN}[✓] Instalado: ${module_name}${NC}"
        return 0
    else
        echo -e "${RED}[✗] Error al instalar: ${module_name}${NC}"
        return 1
    fi
}

# Función para instalar APK (LSPosed/Xposed modules)
install_apk_module() {
    local apk_path=$1
    local apk_name=$(basename "$apk_path")
    
    echo -e "${BLUE}[→] Instalando APK: ${apk_name}${NC}"
    
    if adb install -r "$apk_path" 2>/dev/null; then
        echo -e "${GREEN}[✓] Instalado: ${apk_name}${NC}"
        echo -e "${YELLOW}[!] Recuerda activar el módulo en LSPosed Manager${NC}"
        return 0
    else
        echo -e "${RED}[✗] Error al instalar: ${apk_name}${NC}"
        return 1
    fi
}

# Buscar módulos en el directorio
MODULE_DIR="./magisk_nfc_modules"

if [ ! -d "$MODULE_DIR" ]; then
    echo -e "${RED}[✗] No se encontró el directorio: ${MODULE_DIR}${NC}"
    echo -e "${YELLOW}[!] Ejecuta primero: ./magisk_nfc_module_finder.sh${NC}"
    exit 1
fi

echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  INSTALANDO MÓDULOS${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

# Contadores
INSTALLED_ZIP=0
INSTALLED_APK=0
FAILED=0

# Instalar módulos .zip (Magisk)
echo -e "${BLUE}[*] Instalando módulos Magisk (.zip)...${NC}"
for module in "$MODULE_DIR"/*.zip; do
    if [ -f "$module" ]; then
        if install_magisk_module "$module"; then
            ((INSTALLED_ZIP++))
        else
            ((FAILED++))
        fi
        echo ""
    fi
done

# Instalar módulos .apk (LSPosed/Xposed)
echo -e "${BLUE}[*] Instalando módulos LSPosed/Xposed (.apk)...${NC}"
for apk in "$MODULE_DIR"/*.apk; do
    if [ -f "$apk" ]; then
        if install_apk_module "$apk"; then
            ((INSTALLED_APK++))
        else
            ((FAILED++))
        fi
        echo ""
    fi
done

# Limpiar directorio temporal
echo -e "${YELLOW}[*] Limpiando archivos temporales...${NC}"
adb shell rm -rf "$TEMP_DIR"
echo ""

# Resumen
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  RESUMEN DE INSTALACIÓN${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${GREEN}[✓] Módulos Magisk instalados: ${INSTALLED_ZIP}${NC}"
echo -e "${GREEN}[✓] Módulos APK instalados: ${INSTALLED_APK}${NC}"
if [ $FAILED -gt 0 ]; then
    echo -e "${RED}[✗] Módulos fallidos: ${FAILED}${NC}"
fi
echo ""

# Verificar módulos instalados
echo -e "${BLUE}[i] Módulos Magisk activos:${NC}"
adb shell su -c "magisk --list" 2>/dev/null || echo "  (No se pudo listar)"
echo ""

# Preguntar si reiniciar
echo -e "${YELLOW}[!] Se requiere reiniciar el dispositivo para aplicar cambios${NC}"
read -p "¿Deseas reiniciar ahora? (s/n): " -n 1 -r
echo ""
if [[ $REPLY =~ ^[SsYy]$ ]]; then
    echo -e "${BLUE}[→] Reiniciando dispositivo...${NC}"
    adb reboot
    echo -e "${GREEN}[✓] Dispositivo reiniciando...${NC}"
else
    echo -e "${YELLOW}[!] Recuerda reiniciar manualmente para aplicar los módulos${NC}"
fi

echo ""
echo -e "${BLUE}[i] Instalación completada${NC}"
echo ""
