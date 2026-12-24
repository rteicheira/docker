#!/bin/bash

##########
# Filename: backupDockerCleanup.sh
# Cron job location: /var/scripts
# Backup location: $HOME/docker/
# Date updated: December 24, 2026
#
# Script cleans up the backup location to keep only recent backups.
# Scheduled to run at 4am, every Saturday.
##########

greenBg='\033[30m\033[102m'
lightGrayBg='\033[30m\033[47m'
yellow='\033[93m'
noColor='\033[0m'

# Logging setup
logDir="/var/log/dockerCronLogs"
logFile="${logDir}/dockerCleanupLog-$(date +'%Y%m%dT%H%M%S').log"
sudo mkdir -p "$logDir"
exec > >(sudo tee -a "$logFile") 2>&1

# Configuration
mountPoint="<mount point path>" # Update this to the desired mount point for external storage
daysThreshold=31

# Make sure remote storage is mounted
echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${lightGrayBg}Mounting external storage...${noColor}";
sudo umount ${mountPoint}
sudo mount -t nfs <server>:<server path> ${mountPoint} # Update <server> and <server path> with the appropriate values for your NFS server and path

# Calculate the cutoff date in seconds since epoch
# This creates a timestamp for exactly 31 days ago
cutoffDate=$(date -d "$daysThreshold days ago" +%s)

echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${greenBg}Cleaning up files older than $daysThreshold days (Cutoff: $(date -d @$cutoffDate))${noColor}";

# Loop through files matching your specific prefixes
# Using 'find' to handle potential spaces, though your naming suggests none
find "$mountPoint" -type d -name "keep" -prune -o -type f \( -name "dockGalBack_img_*" -o -name "dockGalBack_data_*" \) -name "*.tar.gz" -print | while read -r file; do
    
    # Extract the filename from the full path
    fileName=$(basename "$file")
    
    # Extract the date string between underscores
    # Logic: It looks for the first occurrence of 8 digits followed by 'T' and 6 digits
    dateStr=$(echo "$fileName" | grep -oP '\d{8}T\d{6}')
    
    if [[ -n "$dateStr" ]]; then
        # Convert yyyymmddThhmmss to a format 'date' understands: yyyymmdd hh:mm:ss
        formattedDate="${dateStr:0:8} ${dateStr:9:2}:${dateStr:11:2}:${dateStr:13:2}"
        
        # Convert file date to seconds since epoch
        fileSeconds=$(date -d "$formattedDate" +%s 2>/dev/null)
        
        # Compare and delete
        if [[ -n "$fileSeconds" ]] && [ "$fileSeconds" -lt "$cutoffDate" ]; then
            echo "Deleting: $fileName (File Date: $formattedDate)"
            rm "$file"
        fi
    fi
done

echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${lightGrayBg}Unmounting external storage...${noColor}"; 
sudo umount ${mountPoint}

echo -e "${yellow}$(date +'%Y-%m-%d %H:%M:%S')${noColor} ${greenBg}Cleanup complete.${noColor}";