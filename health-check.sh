#!/bin/bash

#Linux Server Health Monitoring & Auto-Recovery

#System Information

echo "====================================="
echo "     LINUX SERVER HEALTH MONITOR"
echo "====================================="

echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Ip Address: $(hostname -I)"
echo "Uptime: $(uptime -p)"
echo "Kernal: $(uname -r)"

echo ""
echo "Operating System:"
grep PRETTY_NAME /etc/os-release


#Resource Monitoring

echo ""
echo "===== RESOURCE MONITORING ====="

echo ""
echo "CPU Information:"
mpstat 1 1

echo ""
echo "Memory Information:"
free -h

echo ""
echo "Disk Information:"
df -h /


#Network Connectivity

echo ""
echo "===== NETWORK HEALTH CHECK ====="

if ping -c 2 -W 2 8.8.8.8 > /dev/null 2>&1
then
    echo "Network connectivity: OK"
else
    echo "Network connectivity: Ping Failed!"
fi


#Service Monitoring Function

check_service() {

	service=$1

	if systemctl is-active --quiet "$service"
	then
	    echo "$service is running."
        else
	    echo "$service is down."
	    echo "Restarting $service..."

	    if systemctl restart "$service"
  	    then
		sleep 3

		if systemctl is-active --quiet "$service"
	        then
		    echo "$service recovered successfully."
		else
		    echo "$service recovery failed."
		fi
	    else
		echo "$service restart failed."
            fi
        fi
}


#Service Health Check

echo ""
echo "===== SERVICE HEALTH CHECK ====="

check_service nginx
check_service mysqld



#Website Availability Check

echo ""
echo "===== WEBSITE HEALTH CHECK ====="
	
if curl -f -s --max-time 5 http://localhost > /dev/null
then
    echo "Website is healthy."
else
    echo "Website is unavailable."
fi


#End of Health Check

echo ""
echo "===== HEALTH CHECK COMPLETED ====="
echo "Completed at: $(date)"
echo "====================================="
echo ""
