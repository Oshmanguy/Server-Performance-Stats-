#!/bin/bash

#get total CPU usage
#100 - idle usage = current % usage
TOTAL_CPU=$(top -bn2 -d 1 | grep "Cpu" | tail -n 1 | awk '{print 100 - $8}')

#calculate memory usage using free
AVAILABLE_MEM=$(free -g | awk '/Mem/{print $7}')
TOTAL_MEM=$(free -g | awk '/Mem/{print $2}')
MEM_PERCENT=$(echo "scale=2; (($TOTAL_MEM - $AVAILABLE_MEM) / $TOTAL_MEM) * 100" | bc)

#calculate disk usage
TOTAL_DISK=$(df -P -B1G / | awk 'NR==2 {print $2}')
USED_DISK=$(df -P -B1G / | awk 'NR==2 {print $3}')
TOTAL_DISK_PERCENT=$(df -P -B1G / | awk 'NR==2 {print $5}' | tr -d '%')

#top 5 CPU Processes
TOP_CPU=$(top -bn1 -o %CPU | awk 'NR==8,NR==12 {print NR-7, $12}')

#top 5 Memory Processes
TOP_MEM=$(top -bn1 -o %MEM | awk 'NR==8, NR==12 {print NR-7, $12}')

#print out the data to terminal
echo "-------------CURRENT STATS-------------"
printf "CPU Usage: %s\n" $TOTAL_CPU%
printf "Free RAM: %s GiB\n" $AVAILABLE_MEM
printf "RAM Usage: %s%%\n" $MEM_PERCENT
printf "%d/%d GiB (%.2f%%)\n\n" $USED_DISK $TOTAL_DISK $TOTAL_DISK_PERCENT
printf "The Top 5 CPU Processes:\n"
echo "$TOP_CPU"
printf "\nThe Top 5 Memory Processes:\n"
echo "$TOP_MEM"
echo "---------------------------------------"
