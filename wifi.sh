#!/bin/bash

while getopts "S:P:" opt; do
    case "$opt" in
        S) SSID="$OPTARG" ;;
        P) PASSWORD="$OPTARG" ;;
        *) echo "Usage: $0 -S <SSID> -P <PASSWORD>"; exit 1 ;;
    esac
done

if [[ -z "$SSID" || -z "$PASSWORD" ]]; then
    echo "Usage: $0 -S <SSID> -P <PASSWORD>"
    exit 1
fi

wpa_passphrase "$SSID" "$PASSWORD" >> /etc/wpa_supplicant/wpa_supplicant.conf

wpa_supplicant -B -i wlp0s20f3 -c /etc/wpa_supplicant/wpa_supplicant.conf

sv restart wpa_supplicant
