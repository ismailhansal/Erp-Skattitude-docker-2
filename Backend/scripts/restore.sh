#!/bin/bash
set -e

# Vérifier qu'un fichier de backup est fourni
if [ -z "$1" ]; then
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "❌ ERREUR: Aucun fichier de backup spécifié"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "Usage: $0 <chemin_vers_backup.sql.gz>"
    echo ""
    echo "Exemple:"
    echo "  $0 backups/skattitude_2025-01-15_02-00-00.sql.gz"
    echo ""
    echo "Backups disponibles:"
    ls -lh backups/skattitude_*.sql.gz 2>/dev/null || echo "  Aucun backup trouvé"
    echo ""
    exit 1
fi

BACKUP_FILE="$1"

# Vérifier que le fichier existe
if [ ! -f "$BACKUP_FILE" ]; then
    echo "❌ Fichier introuvable : $BACKUP_FILE"
    exit 1
fi

# Configuration
DB_CONTAINER="mysql_db"
DB_NAME="skattitude"
DB_USER="root"
DB_PASSWORD="root"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "⚠️  RESTAURATION DE BASE DE DONNÉES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📦 Fichier: $BACKUP_FILE"
echo "🗄️  Base de données: $DB_NAME"
echo ""
echo "⚠️  ATTENTION: Cette opération va ÉCRASER"
echo "    toutes les données actuelles !"
echo ""
read -p "Voulez-vous vraiment continuer ? (y/N) " -n 1 -r
echo
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Restauration annulée par l'utilisateur"
    exit 0
fi

echo "🚀 Démarrage de la restauration..."
echo ""

# Décompresser et importer dans MySQL
gunzip < "$BACKUP_FILE" | docker exec -i $DB_CONTAINER mysql -u $DB_USER -p$DB_PASSWORD $DB_NAME

if [ $? -eq 0 ]; then
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "✅ RESTAURATION RÉUSSIE"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "📅 Date: $(date '+%Y-%m-%d %H:%M:%S')"
    echo "📦 Source: $BACKUP_FILE"
    echo "🗄️  Base: $DB_NAME"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
else
    echo ""
    echo "❌ ERREUR lors de la restauration"
    exit 1
fi