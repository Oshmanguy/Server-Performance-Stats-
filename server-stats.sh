#!/bin/bash

#get total CPU usage
#100 - idle ussage = current % usage
TOTAL_CPU=$(top -bn1 | grep "Cpu" | awk '{print 100 - $8}')

echo "$TOTAL_CPU%"
