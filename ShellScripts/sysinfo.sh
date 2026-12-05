#!/bin/bash
# Author: Amogh Agrahari
#!/bin/bash
# Author: Amogh Agrahari

echo "=============================================="
echo " Name: Amogh Agrahari | Roll No: YOUR_ROLL_NO"
echo " Date: $(date)"
echo "=============================================="
echo ""
echo "CPU Model: $(lscpu | awk -F: '/Model name/ {gsub(/^ +/,"",$2); print $2}')"
echo "CPU Cores: $(nproc)"
echo ""
free -h | awk '/Mem:/ {print "Total Memory: "$2"  Used: "$3}'
echo ""
echo "Top 3 processes by CPU usage:"
ps aux --sort=-%cpu | head -4
echo ""
echo "Report generated successfully."
