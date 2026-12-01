#!/usr/bin/env bash
# Regenerates web/index.html from src/budget-dashboard.html (the same page as the web version),
# swapping the CDN spreadsheet reader for the bundled copy so the app works offline.
set -euo pipefail
cd "$(dirname "$0")"
{
  printf '<!doctype html>\n<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">\n'
  printf '<style>:root{color-scheme:light dark}body{margin:0}[hidden]{display:none!important}img{max-width:100%%}</style>\n'
  sed 's#https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js#xlsx.full.min.js#' src/budget-dashboard.html
} > web/index.html
echo "Built web/index.html (version $(cat VERSION))"
