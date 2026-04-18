#!/usr/bin/env bash

while true; do

  repo=$(gh repo list --limit 200 --visibility public | fzf | awk '{print $1}')

  if [ -z "$repo" ]; then
    echo "❌ No repo selected — exiting"
    exit 0
  fi

  echo ""
  echo "Selected public repo: $repo"
  echo "1) Make Private"
  echo "2) Delete"
  echo "3) Back"
  echo "4) Exit"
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
      echo -n "Type DELETE to confirm: "
      read confirm
      if [ "$confirm" = "DELETE" ]; then
        gh repo delete "$repo" --yes || echo "❌ Delete failed"
      else
        echo "❌ Cancelled"
      fi
      ;;

    3)
      continue
      ;;

    4)
      echo "Exiting..."
      exit 0
      ;;

    *)
      echo "Invalid option"
      ;;
  esac

  echo ""
  echo "✔ Done. Returning to list..."

done
