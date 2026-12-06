#!/bin/bash

#get total CPU usage
#100 - idle ussage = current % usage
TOTAL_CPU=$(top -bn1 | grep "Cpu" | awk '{print 100 - $8}')

#calcuate memory ussage using a free
AVILIABLE_MEM=$(free -g | awk '/Mem/{print $7}')
TOTAL_MEM=$(free -g | awk '/Mem/{print $2}')
MEM_PERCENT=$(echo "scale=2; ($AVILIABLE_MEM / $TOTAL_MEM) * 100" | bc)

echo "CPU Usage: $TOTAL_CPU%"
echo "Free RAM: ${AVILIABLE_MEM}Gb"
echo "RAM Usage: $MEM_PERCENT%"
