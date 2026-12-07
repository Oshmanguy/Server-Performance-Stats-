#!/bin/bash

#for switching colours back to no colour
NO_COLOUR="\033[0m"

changeColour() {
  #remove decimal on current val
  local current_val=${1%.*}

  if [ "$current_val" -le 49 ]; then
    #no colour
    printf "\033[0m"
  elif [ "$current_val" -lt 85 ]; then
    #yellow
    printf "\033[1;33m"
  else
    #red
    printf "\033[0;31m"
  fi
}

#get OS version
OS_VERSION=$(cat /etc/os-release | awk -F= '{print $2}' | head -n 2 | tr -d '"' | tr -d '\n')

#get uptime
UPTIME=$(uptime -p | sed 's/up//g')

#get number of logged in users
LOGGED_IN=$(w -h | wc -l)

#get total CPU usage
#100 - idle usage = current % usage
TOTAL_CPU=$(top -bn2 -d 1 | grep "Cpu" | tail -n 1 | awk '{print 100 - $8}')

#calculate memory usage using free
AVAILABLE_MEM=$(free -m | awk '/Mem/{print $7}')
TOTAL_MEM=$(free -m | awk '/Mem/{print $2}')
MEM_PERCENT=$(echo "scale=2; ($TOTAL_MEM - $AVAILABLE_MEM) * 100 / $TOTAL_MEM" | bc)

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
printf "OS Version: %s\n" "$OS_VERSION"
printf "Uptime:%s\n" "$UPTIME"
printf "Number of Logged in Users: %s\n\n" "$LOGGED_IN"
printf "CPU Usage: %b%s%%%b\n" "$(changeColour $TOTAL_CPU)" "$TOTAL_CPU" "$NO_COLOUR"
printf "Free RAM: %s MB\n" $AVAILABLE_MEM
printf "RAM Usage: %b%s%%%b\n" "$(changeColour $MEM_PERCENT)" "$MEM_PERCENT" "$NO_COLOUR"
printf "%d/%d GiB (%.2f%%)\n\n" $USED_DISK $TOTAL_DISK $TOTAL_DISK_PERCENT
printf "The Top 5 CPU Processes:\n"
echo "$TOP_CPU"
printf "\nThe Top 5 Memory Processes:\n"
echo "$TOP_MEM"
echo "---------------------------------------"
