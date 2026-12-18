#!/bin/sh
# Pull the latest datasets from thefrontlinecompass.com into data/.
set -e
mkdir -p data
for f in refinery-strikes eastern-flank-incidents peace-talks; do
  curl -fsSL "https://thefrontlinecompass.com/data/$f.csv" -o "data/$f.csv.tmp" && mv "data/$f.csv.tmp" "data/$f.csv"
  curl -fsSL "https://thefrontlinecompass.com/data/json/$f.json" -o "data/$f.json.tmp" && mv "data/$f.json.tmp" "data/$f.json"
done
