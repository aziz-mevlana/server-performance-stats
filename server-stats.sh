#!/bin/bash

echo "=== SUNUCU PERFORMANS ANALİZİ ==="

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1}')
echo "Toplam CPU Kullanımı: %$CPU_USAGE"

echo "-----------------------------------------"
echo "BELLEK KULLANIMI:"
free -m | awk 'NR==2{printf "Toplam: %s MB | Kullanılan: %s MB | Boş: %s MB\nYüzde: %.2f%%\n", $2, $3, $4+$6, $3*100/$2}'

echo "-----------------------------------------"
echo "DİSK KULLANIMI:"
df -h / | awk 'NR==2{printf "Toplam: %s | Kullanılan %s | Boş: %s\nYüzde: %.2f%%\n", $2, $3,  $4, $5}'

echo "-----------------------------------------"
echo "EN ÇOK CPU TÜKETEN 5 İŞLEM:"
echo "KULLANIM PID KOMUT"
ps -eo pcpu,pid,comm --sort=-pcpu | head -n 6 | tail -n 5

echo "-----------------------------------------"
echo "ÇALIŞMA SÜRESİ:"
uptime | awk -F, '{ sub(/.*load average:/, "", $(NF-2)); printf "Açılma Zamanı: %s | Son 1 Dk: %s | Son 5 Dk: %s | Son 15 Dk: %s\n", $1, $(NF-2), $(NF-1), $NF}'
