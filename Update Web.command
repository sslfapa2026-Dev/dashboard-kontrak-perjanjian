#!/bin/bash
# Dorong versi index.html terbaru ke situs live GitHub Pages.
cd "$(dirname "$0")"
SRC="/Users/hidayatpasada/Documents/00.SSL/Aplikasi HNV/Dashboard Kontrak Premium/index.html"
cp "$SRC" ./index.html
git add -A
if git diff --cached --quiet; then
  echo "Tidak ada perubahan untuk di-update."
else
  git commit -m "Update dashboard $(date '+%Y-%m-%d %H:%M')"
  git push origin main && echo "" && echo "Berhasil! Situs akan diperbarui dalam ~1 menit:" && echo "https://sslfapa2026-dev.github.io/dashboard-kontrak-perjanjian/"
fi
echo ""; read -p "Tekan Enter untuk menutup..."
