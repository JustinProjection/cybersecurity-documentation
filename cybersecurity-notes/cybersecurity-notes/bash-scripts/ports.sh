#!/bin/bash
# ports.sh: loops through common ports and prints the service for each
# Concepts practiced: for loop, case statement, default pattern (*)

for port in 22 25 53 80 443 445 3389 8080
do
    case $port in
        22)   echo "$port = SSH" ;;
        25)   echo "$port = SMTP" ;;
        53)   echo "$port = DNS" ;;
        80)   echo "$port = HTTP" ;;
        443)  echo "$port = HTTPS" ;;
        445)  echo "$port = SMB" ;;
        3389) echo "$port = RDP" ;;
        *)    echo "$port = unknown" ;;
    esac
done
