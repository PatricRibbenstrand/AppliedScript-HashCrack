#!/bin/bash
mkdir -p "$(dirname "$0")/resultat"
LOGG="$(dirname "$0")/resultat/recon_$(date +%F_%H%M).txt"
exec > >(tee "$LOGG") 2>&1
# script.sh - Informationsinsamling i Linux (Övning 0)
# Samlar info om användare, system, hårdvara och nätverk.

echo "========================================="
echo "   RECON-SKRIPT  -  $(date '+%Y-%m-%d %H:%M')"
echo "========================================="

echo ""
echo "===== ANVÄNDARE ====="
hostnamectl
echo ""
echo ""
echo ""
echo ""


cat /etc/passwd | grep "sh$"
id

echo ""
echo "===== PRORAM/SYSTEM ====="
uname -a
cat /etc/os-release | grep "PRETTY_NAME"

echo ""
echo "===== HÅRDVARA ====="
lscpu | grep "Model name"
free -h

echo ""
echo "===== NÄTVERK ====="
echo "--- IP-adresser ---"
hostname -I
ip a | grep "inet "

echo "--- Gränssnitt ---"
ip link show

echo "--- Default gateway ---"
ip route | grep "default"

echo "--- DNS-server ---"
cat /etc/resolv.conf | grep "nameserver"

echo "--- ARP-tabell ---"
ip neigh

echo "--- Test av internetanslutning av egna stacken samt extern anslutning ---"
DNS=$(grep -m1 "^nameserver" /etc/resolv.conf | awk '{print $2}')
GW=$(ip route | awk '/default/ {print $3; exit}')
echo ""
echo ""
echo "--- Test av interna Stacken ---"
ping -c 2 127.0.0.1
echo ""
echo ""
echo "--- Ping gateway ($GW) ---"
ping -c 2 "$GW"
echo ""
echo ""
echo "--- Ping DNS-server ($DNS) ---"
ping -c 2 "$DNS"
echo ""
echo ""
echo "--- Test av namnuppslag ---"
ping -c 2 google.com
echo ""
echo "Gustav H CS26"
echo "===== KLART ===="

