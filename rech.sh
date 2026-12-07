
#!/bin/bash

# Recuperation de la version de Debian
SUITE=$(lsb_release -cs)

# Recuperation de la date et de l'heure
DATE=$(date +%Y-%m-%d_%H-%M-%S)

# Creation du dossier des rapports
mkdir -p "$HOME/rapports"

# Scan des vulnerabilites
debsecan --suite "$SUITE" > "$HOME/rapports/scan_$DATE.txt"

echo "Scan termine le $DATE"
