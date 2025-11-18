#!/bin/bash

# Functia verify-IP care verifica IP-ul unui host folosind nslookup
verify-IP() {
    local hostname=$1
    local expected_ip=$2
    
    # Obținem IP-ul real folosind nslookup
    real_ip=$(nslookup $hostname | grep 'Address:' | tail -n 1 | awk '{ print $2 }')
    
    # Verificăm dacă IP-ul real este diferit de IP-ul așteptat
    if [ "$real_ip" != "$expected_ip" ]; then
        echo "Bogus IP for $hostname in \$HOME/etc/hosts!"
        return 1  # Cod de eroare
    else
        return 0  # IP-ul este corect
    fi
}

# Citim fiecare linie din fișierul $HOME/etc/hosts
while IFS=" - " read -r ip hostname; do
    # Ignorăm liniile goale sau comentariile
    if [ -z "$ip" ] || [[ "$ip" == \#* ]]; then
        continue
    fi
    
    # Apelează funcția verify-IP cu IP-ul și numele de host
    verify-IP "$hostname" "$ip"
done < "$HOME/etc/hosts"
