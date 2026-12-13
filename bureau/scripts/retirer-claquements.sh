#!/bin/bash
# Les claquements de mains ont été retirés du Bureau. Ce script enlève ce qu'ils avaient laissé sur le Mac :
# l'app « Max Oreille » (lancée à chaque ouverture de session), l'ancien service launchd et leur journal.
#   npm run claque-desinstaller
set -u
pkill -f "Max Oreille.app" > /dev/null 2>&1
pkill -f "scripts/claque" > /dev/null 2>&1
pkill -f "server/claque.ts" > /dev/null 2>&1
osascript -e 'tell application "System Events" to delete (every login item whose name is "Max Oreille")' > /dev/null 2>&1
launchctl bootout "gui/$(id -u)/fr.bureau.claque" > /dev/null 2>&1
rm -f "$HOME/Library/LaunchAgents/fr.bureau.claque.plist"
rm -rf "$HOME/Applications/Max Oreille.app"
rm -f "$HOME/Library/Logs/Bureau-claque.log"
echo "✅ Les claquements sont retirés : plus d'app « Max Oreille », plus rien ne se lance à l'ouverture de session."
