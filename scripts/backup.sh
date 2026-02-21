#!/bin/bash
set -e

# Configuration
DB_CONTAINER="mysql_db"
DB_NAME="skattitude"
DB_USER="root"
DB_PASSWORD="root"
BACKUP_DIR="/var/www/backups"
RETENTION_DAYS=90  # Garder les backups 90 jours

# Créer le dossier de backup s'il n'existe pas
mkdir -p "$BACKUP_DIR"

# Nom du fichier avec timestamp
DATE=$(date +'%Y-%m-%d_%H-%M-%S')
BACKUP_FILE="$BACKUP_DIR/skattitude_$DATE.sql.gz"

echo "🚀 Démarrage du backup : $(date)"

# Export MySQL compressé (gzip pour économiser l'espace)
docker exec -i $DB_CONTAINER mysqldump -u $DB_USER -p$DB_PASSWORD $DB_NAME \
  | gzip > "$BACKUP_FILE"

if [ $? -eq 0 ]; then
    echo "✅ Backup créé : $BACKUP_FILE"
    
    # Afficher la taille du fichier
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
    echo "📦 Taille : $SIZE"
    
    # Nettoyer les anciens backups (plus de X jours)
    echo "🧹 Nettoyage des backups de plus de $RETENTION_DAYS jours..."
    find "$BACKUP_DIR" -name "skattitude_*.sql.gz" -mtime +$RETENTION_DAYS -delete
    
    # Compter les backups restants
    COUNT=$(ls -1 "$BACKUP_DIR"/skattitude_*.sql.gz 2>/dev/null | wc -l)
    echo "📊 Nombre de backups : $COUNT"
    
    # Optionnel : Upload cloud (décommenter pour activer)
    # if command -v rclone &> /dev/null; then
    #     echo "☁️ Upload sur Google Drive..."
    #     rclone copy "$BACKUP_FILE" gdrive:SkattitudeBackups/
    #     echo "✅ Backup envoyé sur le cloud"
    # fi
    
else
    echo "❌ Erreur lors du backup"
    exit 1
fi

echo "✨ Backup terminé avec succès : $(date)"