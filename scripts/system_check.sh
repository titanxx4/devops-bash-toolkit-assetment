#!/bin/bash

mkdir -p ../logs
timestamp=$(date '+%Y%m%d_%H%M%S')
log_file="../logs/system_report_${timestamp}.log"
echo "=========================================" | tee -a "$log_file"
echo "system check report - $(date)" | tee -a "$log_file"
echo "=========================================" | tee -a "$log_file"

echo "" | tee -a "$log_file"

echo "=== DISK USAGE ===" | tee -a "log_file"
df -h | tee -a "log_file"
echo "" | tee -a "$log_file"

df -h | grep '/dev/' | while read line; do
   usage=$(echo $line | awk '{print $5}' | tr -d '%')
   mount=$(echo $line | awk '{print $6}')
   if [ $usage -gt 80 ]; then
      echo "warning: Disk usage on $mount is at ${usage}% (exceeds 80%)" | tee -a "$log_file"
   fi
done



echo "=== MEMORY USAGE ===" | tee -a "log_file"
free -h | tee -a "$log_file"
echo "" | tee -a "$log_file"

echo "=== CPU LOAD ===" | tee -a "$log_file"
uptime | tee -a "$log_file"
echo "" | tee -a "$log_file"

echo "=== RUNNING PROCESSES ===" | tee -a "$log_file"
process_count=$(ps aux | wc -1)
echo "total running processes: $process_count" | tee -a "$log_file"

echo "" | tee  -a "log_file"
echo "report saved to: $log_file"

