#!/bin/bash

disk_threshold=75
memory_threshold=80
cpu_threshold=85
process_threshold=80
log_file="alert.log"

log_alert() {
    local message="$1"
    local timestamp
    timestamp=$(date "+%Y-%m-%d %H:%M:%S")

    echo "[ALERT] $message"
    echo "[$timestamp] [ALERT] $message" >> "$log_file"
}

echo "======================= DISK USAGE ================================"

diskusage_value=$(df / | awk 'NR==2 {gsub("%",""); print $5}')

echo "Current Disk Usage: ${diskusage_value}%"

if (( diskusage_value > disk_threshold )); then
    log_alert "High Disk Usage: ${diskusage_value}%"
fi

echo
echo "======================= MEMORY USAGE =============================="

total_memory=$(awk '/MemTotal/ {print $2}' /proc/meminfo)
available_memory=$(awk '/MemAvailable/ {print $2}' /proc/meminfo)

memory=$(( (total_memory - available_memory) * 100 / total_memory ))

echo "Current Memory Usage: ${memory}%"

if (( memory > memory_threshold )); then
    log_alert "High Memory Usage: ${memory}%"
fi

echo
echo "======================= CPU USAGE ================================="

cpu_idle=$(top -bn1 | awk -F',' '/Cpu\(s\)/ {for(i=1;i<=NF;i++) if($i ~ /id/) {gsub(/[^0-9.]/,"",$i); print $i; exit}}')

cpu_percentage=$(awk -v idle="$cpu_idle" 'BEGIN {printf "%.0f", 100-idle}')

echo "Current CPU Usage: ${cpu_percentage}%"

if (( cpu_percentage > cpu_threshold )); then
    log_alert "High CPU Usage: ${cpu_percentage}%"
fi

echo
echo "======================= RUNNING PROCESSES ========================="

echo "Top 10 CPU-consuming processes:"

ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 11

while read -r pid process cpu mem; do
    process_cpu=${cpu%.*}

    if (( process_cpu > process_threshold )); then
        log_alert "High CPU process: $process (PID: $pid), CPU: ${cpu}%"
    fi
done < <(ps -eo pid,comm,%cpu,%mem --sort=-%cpu | tail -n +2)

echo
echo "======================= MONITORING COMPLETED ======================"
