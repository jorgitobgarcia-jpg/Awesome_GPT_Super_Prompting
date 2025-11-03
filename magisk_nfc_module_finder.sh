#!/bin/bash
# Magisk NFC Module Finder & Downloader
# Script para buscar y descargar módulos de Magisk para optimizar NFC Gate

set -e

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Directorio de descarga
DOWNLOAD_DIR="./magisk_nfc_modules"
mkdir -p "$DOWNLOAD_DIR"

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   Magisk NFC Module Finder & Downloader for NFC Gate      ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Función para verificar si un repo existe
check_repo() {
    local repo_url=$1
    local repo_name=$2
    
    echo -e "${YELLOW}[*] Verificando: ${repo_name}${NC}"
    
    if curl -s -o /dev/null -w "%{http_code}" "$repo_url" | grep -q "200"; then
        echo -e "${GREEN}[✓] Repositorio encontrado: ${repo_url}${NC}"
        return 0
    else
        echo -e "${RED}[✗] Repositorio no disponible: ${repo_url}${NC}"
        return 1
    fi
}

# Función para descargar el último release
download_latest_release() {
    local repo=$1
    local name=$2
    local file_pattern=$3
    
    echo -e "${YELLOW}[*] Descargando último release de: ${name}${NC}"
    
    # Obtener URL del último release
    local api_url="https://api.github.com/repos/${repo}/releases/latest"
    local download_url=$(curl -s "$api_url" | grep "browser_download_url.*${file_pattern}" | cut -d '"' -f 4 | head -n 1)
    
    if [ -z "$download_url" ]; then
        echo -e "${RED}[✗] No se encontró archivo de descarga${NC}"
        return 1
    fi
    
    local filename=$(basename "$download_url")
    echo -e "${BLUE}[→] Descargando: ${filename}${NC}"
    
    if curl -L -o "${DOWNLOAD_DIR}/${filename}" "$download_url"; then
        echo -e "${GREEN}[✓] Descargado: ${DOWNLOAD_DIR}/${filename}${NC}"
        return 0
    else
        echo -e "${RED}[✗] Error al descargar${NC}"
        return 1
    fi
}

# Función para obtener información del módulo
get_module_info() {
    local repo=$1
    local api_url="https://api.github.com/repos/${repo}"
    
    echo -e "${BLUE}[i] Información del repositorio:${NC}"
    curl -s "$api_url" | jq -r '
        "  Nombre: \(.name)",
        "  Descripción: \(.description // "N/A")",
        "  Estrellas: \(.stargazers_count)",
        "  Última actualización: \(.updated_at)",
        "  Archivado: \(.archived)"
    ' 2>/dev/null || echo "  (No se pudo obtener información)"
    echo ""
}

echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  MÓDULOS PRINCIPALES PARA NFC GATE${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

# 1. LSPosed Framework (ESENCIAL)
echo -e "${BLUE}[1/15] LSPosed Framework${NC}"
if check_repo "https://github.com/LSPosed/LSPosed" "LSPosed"; then
    get_module_info "LSPosed/LSPosed"
    download_latest_release "LSPosed/LSPosed" "LSPosed" "zygisk-release.zip"
fi
echo ""

# 2. Shamiko (Zygisk - Hide Root)
echo -e "${BLUE}[2/15] Shamiko (Zygisk)${NC}"
if check_repo "https://github.com/LSPosed/LSPosed.github.io" "Shamiko"; then
    get_module_info "LSPosed/LSPosed.github.io"
    download_latest_release "LSPosed/LSPosed.github.io" "Shamiko" "release.zip"
fi
echo ""

# 3. NeoZygisk
echo -e "${BLUE}[3/15] NeoZygisk${NC}"
if check_repo "https://github.com/JingMatrix/NeoZygisk" "NeoZygisk"; then
    get_module_info "JingMatrix/NeoZygisk"
    download_latest_release "JingMatrix/NeoZygisk" "NeoZygisk" "release.zip"
fi
echo ""

# 4. MagiskHide Props Config
echo -e "${BLUE}[4/15] MagiskHide Props Config${NC}"
if check_repo "https://github.com/Didgeridoohan/MagiskHidePropsConf" "MagiskHidePropsConf"; then
    get_module_info "Didgeridoohan/MagiskHidePropsConf"
    download_latest_release "Didgeridoohan/MagiskHidePropsConf" "MagiskHidePropsConf" ".zip"
fi
echo ""

# 5. XPrivacyLua
echo -e "${BLUE}[5/15] XPrivacyLua${NC}"
if check_repo "https://github.com/M66B/XPrivacyLua" "XPrivacyLua"; then
    get_module_info "M66B/XPrivacyLua"
    download_latest_release "M66B/XPrivacyLua" "XPrivacyLua" ".apk"
fi
echo ""

# 6. JustTrustMe (SSL Bypass)
echo -e "${BLUE}[6/15] JustTrustMe${NC}"
if check_repo "https://github.com/Fuzion24/JustTrustMe" "JustTrustMe"; then
    get_module_info "Fuzion24/JustTrustMe"
    echo -e "${YELLOW}[!] Descargar manualmente desde: https://github.com/Fuzion24/JustTrustMe/releases${NC}"
fi
echo ""

# 7. XLogger (de tu lista)
echo -e "${BLUE}[7/15] XLogger${NC}"
if check_repo "https://github.com/Xposed-Modules-Repo/com.luigivampa92.xlogger" "XLogger"; then
    get_module_info "Xposed-Modules-Repo/com.luigivampa92.xlogger"
    download_latest_release "Xposed-Modules-Repo/com.luigivampa92.xlogger" "XLogger" ".apk"
fi
echo ""

# 8. Magisk Enable MIFARE Classic
echo -e "${BLUE}[8/15] Magisk Enable MIFARE Classic${NC}"
if check_repo "https://github.com/theAkito/magisk-enable-mifare-classic" "MIFARE Classic"; then
    get_module_info "theAkito/magisk-enable-mifare-classic"
    download_latest_release "theAkito/magisk-enable-mifare-classic" "MIFARE" ".zip"
fi
echo ""

# 9. Minimal NXP NFC Framework
echo -e "${BLUE}[9/15] Minimal NXP NFC Framework${NC}"
if check_repo "https://github.com/k0mraid3/Magisk-Module-Minimal-NXP-NFC-Framework" "NXP NFC"; then
    get_module_info "k0mraid3/Magisk-Module-Minimal-NXP-NFC-Framework"
    download_latest_release "k0mraid3/Magisk-Module-Minimal-NXP-NFC-Framework" "NXP" ".zip"
fi
echo ""

# 10. PME NFC Fix
echo -e "${BLUE}[10/15] PME NFC Fix${NC}"
if check_repo "https://github.com/tabp0le/pme-nfc-fix-magisk" "PME NFC Fix"; then
    get_module_info "tabp0le/pme-nfc-fix-magisk"
    download_latest_release "tabp0le/pme-nfc-fix-magisk" "PME" ".zip"
fi
echo ""

# 11. Magisk Silencer NFC
echo -e "${BLUE}[11/15] Magisk Silencer NFC${NC}"
if check_repo "https://github.com/f4bio/magisk-silencer-nfc" "Silencer NFC"; then
    get_module_info "f4bio/magisk-silencer-nfc"
    download_latest_release "f4bio/magisk-silencer-nfc" "Silencer" ".zip"
fi
echo ""

# 12. Nethunter for KSU
echo -e "${BLUE}[12/15] Nethunter for KSU${NC}"
if check_repo "https://github.com/shakir2117/Nethunter_4_KSU" "Nethunter KSU"; then
    get_module_info "shakir2117/Nethunter_4_KSU"
    download_latest_release "shakir2117/Nethunter_4_KSU" "Nethunter" ".zip"
fi
echo ""

# 13. Quick Charge Persist Module
echo -e "${BLUE}[13/15] Quick Charge Persist Module${NC}"
if check_repo "https://github.com/HDevices/Quick-Charge-Persist-Module" "Quick Charge"; then
    get_module_info "HDevices/Quick-Charge-Persist-Module"
    download_latest_release "HDevices/Quick-Charge-Persist-Module" "QuickCharge" ".zip"
fi
echo ""

# 14. POCO X3 Game Module
echo -e "${BLUE}[14/15] POCO X3 Game Module${NC}"
if check_repo "https://github.com/mushonnip/pocox3gamemodule" "POCO X3"; then
    get_module_info "mushonnip/pocox3gamemodule"
    download_latest_release "mushonnip/pocox3gamemodule" "POCOX3" ".zip"
fi
echo ""

# 15. Buscar módulos adicionales en GitHub
echo -e "${BLUE}[15/15] Buscando módulos adicionales de NFC...${NC}"
echo -e "${YELLOW}[*] Realizando búsqueda en GitHub API...${NC}"

# Buscar repos relacionados con NFC y Magisk
search_terms=("magisk nfc" "nfc emulation" "nfc gate" "nfc module" "mifare magisk")

for term in "${search_terms[@]}"; do
    echo -e "${BLUE}[→] Buscando: ${term}${NC}"
    curl -s "https://api.github.com/search/repositories?q=${term// /+}+in:name,description&sort=stars&order=desc&per_page=5" | \
    jq -r '.items[] | "  • \(.full_name) - \(.description // "Sin descripción") - ⭐ \(.stargazers_count)"' 2>/dev/null || echo "  (Error en búsqueda)"
    echo ""
done

echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  RESUMEN DE DESCARGAS${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

# Listar archivos descargados
if [ "$(ls -A $DOWNLOAD_DIR 2>/dev/null)" ]; then
    echo -e "${GREEN}[✓] Módulos descargados en: ${DOWNLOAD_DIR}${NC}"
    ls -lh "$DOWNLOAD_DIR" | tail -n +2 | awk '{print "  • " $9 " (" $5 ")"}'
    echo ""
    echo -e "${BLUE}[i] Total de archivos: $(ls -1 $DOWNLOAD_DIR | wc -l)${NC}"
else
    echo -e "${YELLOW}[!] No se descargaron módulos automáticamente${NC}"
    echo -e "${YELLOW}[!] Verifica los enlaces manualmente${NC}"
fi

echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  COMANDOS DE INSTALACIÓN${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""

cat << 'EOF'
# Para instalar módulos Magisk (.zip):
adb push magisk_nfc_modules/*.zip /sdcard/Download/
adb shell su -c "magisk --install-module /sdcard/Download/[module].zip"
adb reboot

# O desde Magisk Manager:
# 1. Abre Magisk Manager
# 2. Ve a "Módulos"
# 3. Toca "Instalar desde almacenamiento"
# 4. Selecciona el archivo .zip
# 5. Reinicia

# Para módulos LSPosed/Xposed (.apk):
adb install magisk_nfc_modules/*.apk
# Luego activa en LSPosed Manager y reinicia

# Para verificar módulos instalados:
adb shell su -c "magisk --list"

# Para habilitar Zygisk (necesario para Shamiko):
adb shell su -c "magisk --enable-zygisk"
adb reboot
EOF

echo ""
echo -e "${BLUE}[i] Script completado${NC}"
echo -e "${YELLOW}[!] IMPORTANTE: Siempre haz backup antes de instalar módulos${NC}"
echo ""
