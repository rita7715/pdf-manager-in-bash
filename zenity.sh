#!/bin/bash
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_LIST=$(echo -e "extract.sh\nmerge.sh\nsimultaneous.sh\nerase.sh\naddpage.sh\nexit")
while true; do
 SELECTED_SCRIPT=$(echo "$SCRIPT_LIST" | zenity --list --title="Choose a script to run" \
   --column="Scripts" --height=300 --width=400)

 if [ -n "$SELECTED_SCRIPT" ] && [ "$SELECTED_SCRIPT" != "exit" ]; then
   bash "$DIR/$SELECTED_SCRIPT"
 elif [ "$SELECTED_SCRIPT" = "exit" ]; then
  break
 fi
done
