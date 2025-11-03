#!/usr/bin/env python3
"""
Script avanzado para buscar módulos NFC en GitHub, XDA y otros repositorios
Utiliza GitHub API y web scraping para encontrar módulos adicionales
"""

import requests
import json
import sys
from datetime import datetime
from typing import List, Dict
import time

class NFCModuleSearcher:
    def __init__(self):
        self.github_api = "https://api.github.com"
        self.results = []
        
    def print_header(self, text):
        print(f"\n{'='*70}")
        print(f"  {text}")
        print(f"{'='*70}\n")
    
    def print_success(self, text):
        print(f"✓ {text}")
    
    def print_info(self, text):
        print(f"ℹ {text}")
    
    def print_warning(self, text):
        print(f"⚠ {text}")
    
    def print_error(self, text):
        print(f"✗ {text}")
    
    def search_github_repos(self, query: str, max_results: int = 10) -> List[Dict]:
        """Busca repositorios en GitHub"""
        self.print_info(f"Buscando en GitHub: '{query}'")
        
        url = f"{self.github_api}/search/repositories"
        params = {
            "q": query,
            "sort": "stars",
            "order": "desc",
            "per_page": max_results
        }
        
        try:
            response = requests.get(url, params=params, timeout=10)
            response.raise_for_status()
            data = response.json()
            
            repos = []
            for item in data.get("items", []):
                repo = {
                    "name": item["name"],
                    "full_name": item["full_name"],
                    "description": item.get("description", "Sin descripción"),
                    "stars": item["stargazers_count"],
                    "url": item["html_url"],
                    "clone_url": item["clone_url"],
                    "updated_at": item["updated_at"],
                    "archived": item.get("archived", False),
                    "language": item.get("language", "N/A")
                }
                repos.append(repo)
            
            self.print_success(f"Encontrados {len(repos)} repositorios")
            return repos
            
        except requests.exceptions.RequestException as e:
            self.print_error(f"Error al buscar en GitHub: {e}")
            return []
    
    def get_latest_release(self, repo_full_name: str) -> Dict:
        """Obtiene el último release de un repositorio"""
        url = f"{self.github_api}/repos/{repo_full_name}/releases/latest"
        
        try:
            response = requests.get(url, timeout=10)
            response.raise_for_status()
            data = response.json()
            
            assets = []
            for asset in data.get("assets", []):
                assets.append({
                    "name": asset["name"],
                    "download_url": asset["browser_download_url"],
                    "size": asset["size"],
                    "content_type": asset["content_type"]
                })
            
            return {
                "tag": data["tag_name"],
                "name": data["name"],
                "published_at": data["published_at"],
                "assets": assets,
                "body": data.get("body", "")
            }
            
        except requests.exceptions.RequestException:
            return None
    
    def search_all_nfc_modules(self):
        """Busca todos los módulos NFC relevantes"""
        self.print_header("BUSCADOR AVANZADO DE MÓDULOS NFC PARA MAGISK")
        
        search_queries = [
            "magisk nfc",
            "nfc emulation magisk",
            "nfc gate module",
            "mifare magisk",
            "hce emulator android",
            "nfc tools magisk",
            "xposed nfc",
            "nfc card emulation",
            "magisk nfc fix",
            "nfc enabler magisk"
        ]
        
        all_repos = {}
        
        for query in search_queries:
            print(f"\n{'─'*70}")
            repos = self.search_github_repos(query, max_results=5)
            
            for repo in repos:
                # Evitar duplicados
                if repo["full_name"] not in all_repos:
                    all_repos[repo["full_name"]] = repo
            
            time.sleep(1)  # Rate limiting
        
        # Mostrar resultados
        self.print_header(f"RESULTADOS ENCONTRADOS: {len(all_repos)} repositorios únicos")
        
        sorted_repos = sorted(all_repos.values(), key=lambda x: x["stars"], reverse=True)
        
        for i, repo in enumerate(sorted_repos, 1):
            print(f"\n[{i}] {repo['full_name']}")
            print(f"    ⭐ Estrellas: {repo['stars']}")
            print(f"    📝 Descripción: {repo['description']}")
            print(f"    🔗 URL: {repo['url']}")
            print(f"    💻 Lenguaje: {repo['language']}")
            print(f"    📅 Actualizado: {repo['updated_at'][:10]}")
            
            if repo['archived']:
                self.print_warning("    ⚠️  Repositorio archivado")
            
            # Intentar obtener último release
            release = self.get_latest_release(repo['full_name'])
            if release:
                print(f"    📦 Último release: {release['tag']} ({release['published_at'][:10]})")
                if release['assets']:
                    print(f"    📥 Archivos disponibles:")
                    for asset in release['assets']:
                        size_mb = asset['size'] / (1024 * 1024)
                        print(f"       • {asset['name']} ({size_mb:.2f} MB)")
                        print(f"         {asset['download_url']}")
            else:
                print(f"    ℹ️  Sin releases (clonar repositorio)")
                print(f"    git clone {repo['clone_url']}")
            
            time.sleep(0.5)  # Rate limiting
        
        # Guardar resultados en JSON
        self.save_results(sorted_repos)
    
    def save_results(self, repos: List[Dict]):
        """Guarda los resultados en un archivo JSON"""
        output_file = "nfc_modules_search_results.json"
        
        data = {
            "search_date": datetime.now().isoformat(),
            "total_repos": len(repos),
            "repositories": repos
        }
        
        try:
            with open(output_file, 'w', encoding='utf-8') as f:
                json.dump(data, f, indent=2, ensure_ascii=False)
            
            self.print_success(f"\nResultados guardados en: {output_file}")
        except Exception as e:
            self.print_error(f"Error al guardar resultados: {e}")
    
    def generate_download_script(self, repos: List[Dict]):
        """Genera un script de descarga personalizado"""
        script_file = "download_found_modules.sh"
        
        script_content = """#!/bin/bash
# Script generado automáticamente para descargar módulos NFC encontrados

set -e

DOWNLOAD_DIR="./nfc_modules_found"
mkdir -p "$DOWNLOAD_DIR"

echo "Descargando módulos NFC encontrados..."
echo ""

"""
        
        for repo in repos:
            release = self.get_latest_release(repo['full_name'])
            if release and release['assets']:
                for asset in release['assets']:
                    if asset['name'].endswith(('.zip', '.apk')):
                        script_content += f"""
# {repo['full_name']} - {asset['name']}
echo "Descargando: {asset['name']}"
curl -L -o "$DOWNLOAD_DIR/{asset['name']}" "{asset['download_url']}"
echo ""

"""
        
        script_content += """
echo "Descarga completada!"
echo "Archivos en: $DOWNLOAD_DIR"
ls -lh "$DOWNLOAD_DIR"
"""
        
        try:
            with open(script_file, 'w') as f:
                f.write(script_content)
            
            import os
            os.chmod(script_file, 0o755)
            
            self.print_success(f"Script de descarga generado: {script_file}")
            self.print_info(f"Ejecuta: ./{script_file}")
        except Exception as e:
            self.print_error(f"Error al generar script: {e}")

def main():
    print("""
╔════════════════════════════════════════════════════════════╗
║   Buscador Avanzado de Módulos NFC para Magisk/Xposed     ║
║                  GitHub API Search Tool                    ║
╚════════════════════════════════════════════════════════════╝
    """)
    
    searcher = NFCModuleSearcher()
    
    try:
        searcher.search_all_nfc_modules()
        
        print("\n" + "="*70)
        print("  BÚSQUEDA COMPLETADA")
        print("="*70)
        print("\nArchivos generados:")
        print("  • nfc_modules_search_results.json - Resultados en formato JSON")
        print("\nPara más información, revisa:")
        print("  • ENLACES_DESCARGA_NFC.txt - Lista completa de enlaces")
        print("  • magisk_nfc_module_finder.sh - Script de descarga automática")
        print("\n")
        
    except KeyboardInterrupt:
        print("\n\n⚠️  Búsqueda interrumpida por el usuario")
        sys.exit(0)
    except Exception as e:
        print(f"\n✗ Error inesperado: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()
