#!/bin/bash
# Script automatizado para descargar TODOS los módulos NFC para Magisk
# Descarga directa desde GitHub releases

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Directorio de descarga
DOWNLOAD_DIR="./magisk_nfc_modules"
mkdir -p "$DOWNLOAD_DIR"

echo -e "${CYAN}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║     DESCARGADOR AUTOMÁTICO DE MÓDULOS NFC PARA MAGISK     ║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Contadores
TOTAL=0
SUCCESS=0
FAILED=0

# Función para descargar archivo
download_file() {
    local url=$1
    local name=$2
    local filename=$(basename "$url")
    
    echo -e "${YELLOW}[*] Descargando: ${name}${NC}"
    echo -e "${BLUE}    URL: ${url}${NC}"
    
    ((TOTAL++))
    
    if curl -L -f -o "${DOWNLOAD_DIR}/${filename}" "$url" 2>/dev/null; then
        echo -e "${GREEN}[✓] Descargado: ${filename}${NC}"
        ((SUCCESS++))
        return 0
    else
        echo -e "${RED}[✗] Error al descargar${NC}"
        ((FAILED++))
        return 1
    fi
    echo ""
}

echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  DESCARGANDO MÓDULOS ESENCIALES${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

# 1. LSPosed Framework
download_file \
    "https://github.com/LSPosed/LSPosed/releases/download/v1.9.2/LSPosed-v1.9.2-7024-zygisk-release.zip" \
    "LSPosed Framework"

# 2. Shamiko
download_file \
    "https://github.com/LSPosed/LSPosed.github.io/releases/download/shamiko-366/Shamiko-v0.7.4-366-release.zip" \
    "Shamiko (Hide Root)"

# 3. NeoZygisk Release
download_file \
    "https://github.com/JingMatrix/NeoZygisk/releases/download/v2.2/NeoZygisk-v2.2-266-release.zip" \
    "NeoZygisk Release"

# 4. NeoZygisk Debug
download_file \
    "https://github.com/JingMatrix/NeoZygisk/releases/download/v2.2/NeoZygisk-v2.2-266-debug.zip" \
    "NeoZygisk Debug"

# 5. MagiskHide Props Config
download_file \
    "https://github.com/Didgeridoohan/MagiskHidePropsConf/releases/download/v6.1.2/MagiskHidePropsConf_v6.1.2.zip" \
    "MagiskHide Props Config"

echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  DESCARGANDO MÓDULOS XPOSED${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

# 6. XPrivacyLua
download_file \
    "https://github.com/M66B/XPrivacyLua/releases/download/1.32/XPrivacyLua-1.32-release.apk" \
    "XPrivacyLua"

# 7. XLogger
download_file \
    "https://github.com/Xposed-Modules-Repo/com.luigivampa92.xlogger/releases/download/2-0.7.1/com.luigivampa92.xlogger_0.7.1_release_20032023_1720.apk" \
    "XLogger"

# 8. AppOpsX
download_file \
    "https://github.com/8enet/AppOpsX/releases/download/v1.8.0/AppOpsX-v1.8.0.apk" \
    "AppOpsX"

echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  DESCARGANDO MÓDULOS NFC ESPECÍFICOS${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

# 9. Nethunter for KSU
download_file \
    "https://github.com/shakir2117/Nethunter_4_KSU/releases/download/v1.0/kalifs-minimal-arm64-KSU.zip" \
    "Nethunter for KSU"

# 10. NFC Tools (F-Droid)
download_file \
    "https://f-droid.org/repo/com.wakdev.wdnfc_32.apk" \
    "NFC Tools"

echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  INTENTANDO DESCARGAR MÓDULOS ADICIONALES${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

# Intentar descargar desde repositorios (pueden requerir compilación)
echo -e "${YELLOW}[!] Los siguientes módulos pueden requerir compilación manual:${NC}"
echo ""

# Lista de repos para clonar
REPOS_TO_CLONE=(
    "https://github.com/theAkito/magisk-enable-mifare-classic"
    "https://github.com/k0mraid3/Magisk-Module-Minimal-NXP-NFC-Framework"
    "https://github.com/tabp0le/pme-nfc-fix-magisk"
    "https://github.com/f4bio/magisk-silencer-nfc"
    "https://github.com/mushonnip/pocox3gamemodule"
    "https://github.com/HDevices/Quick-Charge-Persist-Module"
)

for repo in "${REPOS_TO_CLONE[@]}"; do
    repo_name=$(basename "$repo")
    echo -e "${BLUE}[→] Clonando: ${repo_name}${NC}"
    
    if git clone --depth 1 "$repo" "${DOWNLOAD_DIR}/${repo_name}" 2>/dev/null; then
        echo -e "${GREEN}[✓] Clonado: ${repo_name}${NC}"
        echo -e "${YELLOW}[!] Revisa ${DOWNLOAD_DIR}/${repo_name} para instrucciones de compilación${NC}"
    else
        echo -e "${RED}[✗] Error al clonar${NC}"
    fi
    echo ""
done

# Buscar releases adicionales usando GitHub API
echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  BUSCANDO MÓDULOS ADICIONALES EN GITHUB${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

search_github() {
    local query=$1
    echo -e "${CYAN}[*] Buscando: ${query}${NC}"
    
    curl -s "https://api.github.com/search/repositories?q=${query}+in:name,description&sort=stars&order=desc&per_page=5" | \
    jq -r '.items[] | "  • \(.full_name) - ⭐ \(.stargazers_count)\n    \(.html_url)\n    \(.description // "Sin descripción")\n"' 2>/dev/null || \
    echo -e "${RED}  (Error en búsqueda)${NC}"
    echo ""
}

search_github "magisk+nfc"
search_github "nfc+emulation+magisk"
search_github "nfc+gate+module"
search_github "mifare+magisk"
search_github "hce+emulator"

# Resumen
echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  RESUMEN DE DESCARGAS${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

echo -e "${BLUE}[i] Total de intentos: ${TOTAL}${NC}"
echo -e "${GREEN}[✓] Descargas exitosas: ${SUCCESS}${NC}"
if [ $FAILED -gt 0 ]; then
    echo -e "${RED}[✗] Descargas fallidas: ${FAILED}${NC}"
fi
echo ""

# Listar archivos descargados
if [ "$(ls -A $DOWNLOAD_DIR 2>/dev/null)" ]; then
    echo -e "${GREEN}[✓] Archivos descargados en: ${DOWNLOAD_DIR}${NC}"
    echo ""
    echo -e "${CYAN}Módulos .zip (Magisk):${NC}"
    find "$DOWNLOAD_DIR" -name "*.zip" -type f -exec basename {} \; | while read file; do
        echo -e "  ${GREEN}✓${NC} $file"
    done
    echo ""
    echo -e "${CYAN}Módulos .apk (LSPosed/Xposed):${NC}"
    find "$DOWNLOAD_DIR" -name "*.apk" -type f -exec basename {} \; | while read file; do
        echo -e "  ${GREEN}✓${NC} $file"
    done
    echo ""
    echo -e "${CYAN}Repositorios clonados:${NC}"
    find "$DOWNLOAD_DIR" -type d -maxdepth 1 ! -path "$DOWNLOAD_DIR" -exec basename {} \; | while read dir; do
        echo -e "  ${BLUE}📁${NC} $dir"
    done
else
    echo -e "${YELLOW}[!] No se descargaron archivos${NC}"
fi

echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  PRÓXIMOS PASOS${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

cat << 'EOF'
1. Revisa los archivos descargados en: ./magisk_nfc_modules/

2. Para instalar módulos Magisk (.zip):
   ./nfc_module_installer.sh

3. O manualmente:
   adb push magisk_nfc_modules/*.zip /sdcard/Download/
   adb shell su -c "magisk --install-module /sdcard/Download/[modulo].zip"
   adb reboot

4. Para módulos Xposed (.apk):
   adb install magisk_nfc_modules/[modulo].apk
   # Luego activa en LSPosed Manager

5. Para repositorios clonados:
   - Lee el README.md de cada repo
   - Compila según instrucciones
   - Instala el .zip resultante

6. Orden de instalación recomendado:
   a) LSPosed Framework
   b) Habilitar Zygisk en Magisk
   c) Shamiko
   d) Módulos NFC específicos
   e) Módulos Xposed adicionales

⚠️  IMPORTANTE:
   - Haz backup completo antes de instalar
   - Instala de uno en uno y reinicia
   - Verifica estabilidad después de cada módulo
   - Lee la documentación de cada módulo

📖 Documentación completa: ./ENLACES_DESCARGA_NFC.txt
EOF

echo ""
echo -e "${BLUE}[i] Descarga completada${NC}"
echo ""
