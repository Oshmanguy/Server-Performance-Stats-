#!/bin/bash

#get total CPU usage
#100 - idle ussage = current % usage
TOTAL_CPU=$(top -bn1 | grep "Cpu" | awk '{print 100 - $8}')

#calcuate memory ussage using a free
AVILIABLE_MEM=$(free -g | awk '/Mem/{print $7}')
TOTAL_MEM=$(free -g | awk '/Mem/{print $2}')
MEM_PERCENT=$(echo "scale=2; ($AVILIABLE_MEM / $TOTAL_MEM) * 100" | bc)

#calculate disk usage
TOTAL_DISK_USEAGE=$(df -P -B1G / | awk 'NR==2 {print $2}')
USED_DISK=$(df -P -B1G / | awk 'NR==2 {print $3}')
TOTAL_DISK_PERRCENT=$(df -P -B1G / | awk 'NR==2 {print $5}' | tr -d '%')
echo "CPU Usage: $TOTAL_CPU%"
echo "Free RAM: ${AVILIABLE_MEM}Gb"
echo "RAM Usage: $MEM_PERCENT%"
printf "%d/%dGb %.2f%%" $USED_DISK $TOTAL_DISK_USEAGE $TOTAL_DISK_PERRCENT
