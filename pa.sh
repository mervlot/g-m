#!/usr/bin/env bash

while true; do

  # Added --visibility private to only list private repositories
  repo=$(gh repo list --limit 200 --visibility private | fzf | awk '{print $1}')

  # Exit if nothing selected
  if [ -z "$repo" ]; then
    echo "❌ No repo selected — exiting"
    exit 0
  fi

  echo ""
  echo "Selected: $repo"
  echo "1) Make Private"
  echo "2) Make Public"
  echo "3) Delete"
  echo "4) Back to repo list"
  echo "5) Exit"
  echo -n "Choose: "
  read choice

  case $choice in
    1)
      echo "→ Making private..."
      gh repo edit "$repo" \
        --visibility private \
        --accept-visibility-change-consequences \
      || echo "❌ Failed"
      ;;

    2)
      echo "→ Making public..."
      gh repo edit "$repo" \
        --visibility public \
        --accept-visibility-change-consequences \
      || echo "❌ Failed"
      ;;

    3)
      echo -n "Type DELETE to confirm: "
      read confirm
      if [ "$confirm" = "DELETE" ]; then
        gh repo delete "$repo" --yes || echo "❌ Delete failed"
      else
        echo "❌ Cancelled"
      fi
      ;;

    4)
      continue   # go back to fzf list
      ;;

    5)
      echo "Exiting..."
      exit 0
      ;;

    *)
      echo "Invalid choice"
      ;;
  esac

  echo ""
  echo "✔ Done. Returning..."

done
