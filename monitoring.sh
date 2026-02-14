

arch=$(uname -a)
cpu_physical=$(lscpu | grep "Socket(s)" | awk '{print $2}')
cpu_virtual=$(nproc)
ram_used=$(free --mega | awk '/Mem/ {printf("%d/%dMB (%.2f%%)\n", $3,$2, $3/$2*100)}')
disk_used=$(df -Bg --total | grep total | awk '{printf("%d/%dGB (%.2f%%)", $3,$2,$5)}')
cpu_load=$(top -bn1 | grep "%Cpu(s)" | awk -F',' '{print 100 - $4"%"}')
last_boot=$(who -b | awk '{print $3 " " $4}')
tcp_conn=$(ss -ta | grep -c ESTAB)
usr_log=$(who | wc -l)
ip_addr=$(hostname -I)
mac_addr=$(ip link show | awk '/ether/ {print $2}')

echo "
Architicture: $arch
CPU physical: $cpu_physical
CPU virtual: $cpu_virtual
RAM usage: $ram_used
DISK usage: $disk_used
CPU load: $cpu_load
Last boot: $last_boot
TCP connection: $tcp_conn ESTABLISHED
User logged: $usr_log
Network: IP $ip_addr ($mac_addr)
"
