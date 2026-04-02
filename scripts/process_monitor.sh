#!/bin/bash

mkdir -p ../logs
log_file="../logs/process_monitor.log"

log_action() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$log_file"
}

services=("nginx" "ssh" "docker")

echo "========================================="
echo "Process Monitor - $(date)"
echo "========================================="

for service in "${services[@]}"; do
    if pgrep -x "$service" > /dev/null 2>&1; then
        echo "$service: RUNNING"
        log_action "$service is RUNNING"
    else
        echo "$service: STOPPED"
        log_action "$service is STOPPED"
        
        if command -v systemctl > /dev/null 2>&1; then
            echo "  Attempting to restart $service..."
            sudo systemctl restart "$service" 2>/dev/null
            sleep 2
            
            if pgrep -x "$service" > /dev/null 2>&1; then
                echo "  $service: RESTARTED successfully"
                log_action "$service was RESTARTED"
            else
                echo "  $service: FAILED to restart"
                log_action "$service FAILED to restart"
            fi
        else
            echo "  (Simulation) Would restart $service"
            log_action "$service would be RESTARTED (simulation)"
        fi
    fi
    echo ""
done

echo "Log saved to: $log_file"
