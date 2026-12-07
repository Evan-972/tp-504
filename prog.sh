
#!/bin/bash

# Demander l'heure du scan
read -p "Heure du scan (0-23) : " HEURE
read -p "Minute du scan (0-59) : " MINUTE

# Verification des valeurs
if ! [[ "$HEURE" =~ ^([01]?[0-9]|2[0-3])$ && "$MINUTE" =~ ^[0-5]?[0-9]$ ]]; then
    echo "Heure ou minute invalide"
    exit 1
fi

# Recuperation du chemin absolu du script
SCRIPT="$(dirname "$(realpath "$0")")/rech.sh"

# Programmation avec cron
(crontab -l 2>/dev/null | grep -Fv "$SCRIPT"
echo "$MINUTE $HEURE * * * /bin/bash \"$SCRIPT\"") | crontab -

echo "Scan programme tous les jours a $HEURE:$MINUTE"

