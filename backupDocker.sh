#!/bin/bash

##########
# Filename: backupDocker.sh
# Cron job location: /var/scripts
# Backup location: $HOME/docker/
# Date updated: December 24, 2026
#
# Script makes a backup of all the Docker containers and volumes and saves them to a specified location.
# Scheduled to run at 1am, every third day.
##########

greenBg='\033[30m\033[102m'
lightGrayBg='\033[30m\033[47m'
yellow='\033[93m'
noColor='\033[0m'
saveDate=$(date +'%Y%m%dT%H%M%S')

# Logging setup
logDir="/var/log/dockerCronLogs"
logFile="${logDir}/dockerBackupLog-${saveDate}.log"
sudo mkdir -p "$logDir"
exec > >(sudo tee -a "$logFile") 2>&1

# Configuration
saveLocation="<save location>" # Update this to the desired backup location
saveHeaderName="dockGalBack"
locDataLocation="/data/volumes"
mountPoint="<mount point path>" # Update this to the desired mount point for external storage

# Make sure remote storage is mounted
echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${lightGrayBg}Mounting external storage...${noColor}"; 
sudo umount ${mountPoint}
sudo mount -t nfs <server>:<server path> ${mountPoint} # Update <server> and <server path> with the appropriate values for your NFS server and path

# Make backups of the container images
# echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${lightGrayBg}Starting Docker container backups...${noColor}";
# docker export freshrss | gzip > "${saveLocation}/${saveHeaderName}_img_${saveDate}_freshrss.tar.gz"
# docker export homebox | gzip > "${saveLocation}/${saveHeaderName}_img_${saveDate}_homebox.tar.gz"

# Make backups of Docker volumes
echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${lightGrayBg}Starting Docker volume snapshots...${noColor}";
/usr/local/bin/docker-volume-snapshot create portainer_data "${saveLocation}/${saveHeaderName}_data_${saveDate}_portainerData-data.tar.gz" 2>/dev/null
/usr/local/bin/docker-volume-snapshot create wg-easy_etc_wireguard "${saveLocation}/${saveHeaderName}_data_${saveDate}_wgEasyEtcWireguard-data.tar.gz" 2>/dev/null

echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${lightGrayBg}Starting Docker volume backups not managed by Docker...${noColor}";

tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_convertxAll.tar.gz" ${locDataLocation}/convertx 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_freshrssAll.tar.gz" ${locDataLocation}/freshrss 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_gluetunAll.tar.gz" ${locDataLocation}/gluetun 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_homeboxAll.tar.gz" ${locDataLocation}/homebox 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_homepageAll.tar.gz" ${locDataLocation}/homepage 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_hometubeAll.tar.gz" ${locDataLocation}/hometube 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_karakeepAll.tar.gz" ${locDataLocation}/karakeep 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_kumaAll.tar.gz" ${locDataLocation}/kuma 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_nginproxyAll.tar.gz" ${locDataLocation}/nginproxy 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_paperlessAll.tar.gz" ${locDataLocation}/paperless 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_rustdeskAll.tar.gz" ${locDataLocation}/rustdesk 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_slashAll.tar.gz" ${locDataLocation}/slash 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_tinyauthAll.tar.gz" ${locDataLocation}/tinyauth 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_transmissionAll.tar.gz" ${locDataLocation}/transmission 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_vaultwardenAll.tar.gz" ${locDataLocation}/vaultwarden 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_wikiAll.tar.gz" ${locDataLocation}/wiki 2>/dev/null
tar -czf "${saveLocation}/${saveHeaderName}_data_${saveDate}_wiki3All.tar.gz" ${locDataLocation}/wiki3 2>/dev/null

echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${greenBg}Docker backup complete.${noColor}";

# Move backups to the remote storage
echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${lightGrayBg}Moving backups to external storage...${noColor}";
mv ${saveLocation}/${saveHeaderName}_*.tar.gz ${mountPoint} 2>/dev/null

echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${lightGrayBg}Unmounting external storage...${noColor}"; 
sudo umount ${mountPoint}

echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${greenBg}Backup complete.${noColor}";