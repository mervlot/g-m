#!/bin/bash
set -e

echo "Select repository type:"
echo "1) Public (pp.sh)"
echo "2) Private (pa.sh)"
echo "3) Both (p.sh)"
read -p "Enter choice [1-3]: " choice

case "$choice" in
  1)
    bash ./pp.sh
    ;;
  2)
    bash ./pa.sh
    ;;
  3)
    bash ./p.sh
    ;;
  *)
    echo "Invalid choice. Exiting."
    exit 1
    ;;
esac
