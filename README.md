
# Linux Server Health Monitoring & Auto-Recovery

## Project Overview

A lightweight Bash-based Linux server monitoring and automated service recovery solution designed to monitor system resources, network connectivity, service availability, and website health.

The project automatically detects stopped Nginx and MySQL services, attempts to recover them, verifies their running status, and maintains monitoring logs through scheduled cron jobs.

## Project Objectives

- Monitor Linux server health and system resources.
- Detect stopped services automatically.
- Automate service recovery.
- Verify website availability.
- Maintain persistent monitoring logs.
- Reduce manual server administration.

## System Architecture

<p align="center">
  <img src="docs/architecture.svg" alt="Linux server health monitoring architecture" width="550" style="width: 100%; max-width: 550px;">
</p>

## Features

- System information and uptime monitoring
- CPU, memory, and disk monitoring
- Network connectivity checks
- Nginx and MySQL service monitoring
- Automatic service restart and recovery verification
- HTTP website availability checks
- Persistent monitoring logs
- Automated execution every minute using cron

## Technologies Used

**Virtual machine**

![CentOS Stream 9 · Linux server environment](https://img.shields.io/badge/CentOS%20Stream%209-Linux%20server%20environment-475569?style=flat&labelColor=334155&logo=centos&logoColor=white)
![Vagrant · VM management](https://img.shields.io/badge/Vagrant-VM%20management-475569?style=flat&labelColor=334155&logo=vagrant&logoColor=white)
![VMware Fusion · Virtualization](https://img.shields.io/badge/VMware%20Fusion-Virtualization-475569?style=flat&labelColor=334155&logo=vmware&logoColor=white)

**Services**

![Nginx · Web server](https://img.shields.io/badge/Nginx-Web%20server-475569?style=flat&labelColor=334155&logo=nginx&logoColor=white)
![MySQL · Database server](https://img.shields.io/badge/MySQL-Database%20server-475569?style=flat&labelColor=334155&logo=mysql&logoColor=white)
![systemd · Service management](https://img.shields.io/badge/systemd-Service%20management-475569?style=flat&labelColor=334155)

**Monitoring and automation**

![Bash · Monitoring and automation](https://img.shields.io/badge/Bash-Monitoring%20and%20automation-475569?style=flat&labelColor=334155&logo=gnubash&logoColor=white)
![Sysstat · CPU monitoring](https://img.shields.io/badge/Sysstat-CPU%20monitoring-475569?style=flat&labelColor=334155)
![Cron · Automated scheduling](https://img.shields.io/badge/Cron-Automated%20scheduling-475569?style=flat&labelColor=334155)
![curl · Website health checks](https://img.shields.io/badge/curl-Website%20health%20checks-475569?style=flat&labelColor=334155&logo=curl&logoColor=white)

**Version control**

![Git · Version control](https://img.shields.io/badge/Git-Version%20control-475569?style=flat&labelColor=334155&logo=git&logoColor=white)
![GitHub · Repository hosting](https://img.shields.io/badge/GitHub-Repository%20hosting-475569?style=flat&labelColor=334155&logo=github&logoColor=white)

## Virtual Machine Configuration

| Guest | Configuration | Resources and provider | Configuration |
| --- | --- | --- | --- |
| Hostname | `server01` | CPU | 2 vCPU |
| Operating system | CentOS Stream 9 | RAM | 2 GB |
| Architecture | ARM64 | Virtualization provider | VMware Desktop |

## Project Structure

```text
linux-server-health-monitor/
├── Vagrantfile
├── health-check.sh
├── screenshots/
├── .gitignore
├── LICENSE
└── README.md
```

## Installation and Setup

### 1. Start the Virtual Machine

```bash
vagrant up
vagrant ssh
```

### 2. Install Required Packages

```bash
sudo dnf update -y
sudo dnf install nginx mysql-server sysstat cronie iputils -y
```

Ensure that curl is installed:

```bash
curl --version
```

### 3. Start and Enable Services

```bash
sudo systemctl enable --now nginx
sudo systemctl enable --now mysqld
sudo systemctl enable --now crond
```

### 4. Execute the Monitoring Script

Copy health-check.sh into the Linux VM, then run:

```bash
chmod +x health-check.sh
sudo ./health-check.sh
```

## Monitoring Components

| Component | Command |
|---|---|
| Hostname | hostname |
| IP Address | hostname -I |
| System Uptime | uptime -p |
| Kernel Version | uname -r |
| CPU | mpstat 1 1 |
| Memory | free -h |
| Disk | df -h / |
| Network | ping |
| Service Status | systemctl is-active |
| Service Recovery | systemctl restart |
| Website Availability | curl |

## Automatic Service Recovery

The monitoring script checks the running status of Nginx and MySQL using systemd.

When a service is detected as inactive:

1. The service failure is identified.
2. A restart is attempted.
3. The script waits for three seconds.
4. The service status is checked again.
5. The recovery result is displayed and recorded when logging is enabled.

## Cron Job Automation

Install the monitoring script into a permanent location:

```bash
sudo install -o root -g root -m 755 health-check.sh /usr/local/bin/health-check.sh
```

Configure the root crontab:

```bash
sudo crontab -e
```

Add the following cron job:

```cron
* * * * * /usr/local/bin/health-check.sh >> /var/log/health-check.log 2>&1
```

The script executes automatically every minute and appends monitoring results and error messages to the log file.

Verify the scheduled job:

```bash
sudo crontab -l
```

## Log Management

Monitoring logs are stored in:

```text
/var/log/health-check.log
```

View all logs:

```bash
sudo cat /var/log/health-check.log
```

Monitor logs in real time:

```bash
sudo tail -f /var/log/health-check.log
```

Identify successful service recovery events:

```bash
sudo grep "recovered successfully" /var/log/health-check.log
```

## Testing Automatic Recovery

On the test server, simulate service failures:

```bash
sudo systemctl stop nginx mysqld
```

Verify that the services are inactive:

```bash
systemctl is-active nginx
systemctl is-active mysqld
```

The next scheduled cron execution detects the stopped services and attempts to restart them.

Verify successful recovery:

```bash
systemctl is-active nginx
systemctl is-active mysqld
curl -I http://localhost
```

## Implementation Screenshots

### 1. Linux Server Configuration

CentOS Stream 9 server information, CPU architecture, memory, and network configuration.

![Server Configuration](screenshots/01-server-configuration.png)

### 2. Service Status

Nginx and MySQL services running successfully.

![Service Status](screenshots/02-service-status.png)

### 3. Hosted Website

Website hosted using the Nginx web server.

![Hosted Website](screenshots/03-hosted-website.png)

### 4. System Health Monitoring

Complete system health report generated by the Bash monitoring script.

![System Health Monitoring](screenshots/04-system-health-monitor.png)

### 5. Service Failure Simulation

Manual service failure simulation to demonstrate recovery functionality.

![Service Failure](screenshots/05-service-failure.png)

### 6. Automatic Service Recovery

Detection and automatic recovery of stopped Nginx and MySQL services.

![Automatic Recovery](screenshots/06-automatic-recovery.png)

### 7. Cron Job Configuration

Scheduled monitoring execution using the Linux cron service.

![Cron Configuration](screenshots/07-cron-configuration.png)

### 8. Persistent Monitoring Logs

Monitoring results and historical service recovery activities.

![Monitoring Logs](screenshots/08-monitoring-logs.png)

### 9. Fully Automated Service Recovery

Cron-based service failure detection and recovery without manual script execution.

![Automated Recovery](screenshots/09-automated-recovery.png)

## Skills Demonstrated

- Linux System Administration
- Bash Shell Scripting
- Infrastructure Monitoring
- Service Management
- Automated Service Recovery
- Task Scheduling
- Network Troubleshooting
- Log Management
- Virtualization
- Version Control
- Technical Documentation

## Limitations and Future Improvements

This project is designed for learning and demonstration purposes.

Potential future improvements include:

- Resource utilization thresholds
- Email or Telegram notifications
- Automated log rotation
- Service restart limits
- Overlapping execution prevention
- Database-level health checks
- Multi-server monitoring
- HTML monitoring dashboard

## License

This project is licensed under the MIT License.

See the [LICENSE](LICENSE) file for details.
