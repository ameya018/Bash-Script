Linux System Monitoring and Log Analysis Scripts
This repository contains two basic Bash scripts for common Linux administration tasks.
1. System Health Monitoring
Script: SystemHealthMonitoringScript.sh

Checks:
- Disk usage of the root filesystem
- Memory usage
- Overall CPU usage
- Top CPU-consuming processes
The script prints system information to the console and writes alerts to alert.log when configured thresholds are exceeded.
Run
chmod +x system_monitor.sh
./SystemHealthMonitoringScript.sh
Configure thresholds
Edit the values at the beginning of the script:
disk_threshold=75
memory_threshold=80
cpu_threshold=85
process_threshold=80
An alert is generated when a metric is greater than its configured threshold.


2. Web Server Log Analyzer
Script: LogAnalyzer.sh

Analyzes an Apache or Nginx access log and reports:
- Total number of requests
- Number of HTTP 404 responses
- Top five requested pages
- Top five IP addresses by request count
- HTTP status code summary
Run
chmod +x LogAnalyzer.sh
./LogAnalyzer.sh /path/to/access.log
Example log locations:

Nginx
/var/log/nginx/access.log
Apache on Ubuntu/Debian
/var/log/apache2/access.log
The log analyzer expects the standard Apache/Nginx Combined Log Format. Custom log formats may require changes to the awk field numbers.
Requirements
- Linux
- Bash
- Standard command-line utilities: awk, sort, uniq, head, wc, ps, df, and top
Notes
- The system monitoring script runs once and exits. Schedule it with cron or add a loop if continuous monitoring is required.
- The log analyzer reads the specified log file and prints a report; it does not modify the log.
- Run commands with sufficient permissions if the log file is restricted.
