#!/bin/bash

log_file="$1"

if [ -z "$log_file" ]; then
    echo "Usage: $0 <log_file>"
    exit 1
fi

if [ ! -f "$log_file" ]; then
    echo "Error: Log file not found!"
    exit 1
fi

echo "======================================"
echo "       WEB SERVER LOG ANALYZER"
echo "======================================"

# Total requests
total_requests=$(wc -l < "$log_file")

echo
echo "Total Requests: $total_requests"

# Count 404 errors
error_404=$(awk '$9 == 404 {count++} END {print count+0}' "$log_file")

echo "Total 404 Errors: $error_404"

# Most requested pages
echo
echo "========== TOP 5 REQUESTED PAGES =========="

awk '{print $7}' "$log_file" |
sort |
uniq -c |
sort -nr |
head -5

# IP addresses with most requests
echo
echo "========== TOP 5 IP ADDRESSES ============="

awk '{print $1}' "$log_file" |
sort |
uniq -c |
sort -nr |
head -5

# HTTP status code summary
echo
echo "========== HTTP STATUS SUMMARY ============"

awk '{print $9}' "$log_file" |
sort |
uniq -c |
sort -nr

echo
echo "========== ANALYSIS COMPLETED ============="
