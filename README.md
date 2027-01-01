# csc 4726 final project : mini office server
Name: Hibba Fatima
Registration no: 2312280
section:D
N= 280

## setup.sh
it creates 2 groups 4 users team folders and backup folder it checks before creating anyting again
Run: 'sudo ./setup.sh 280'
 
## backup.sh
it checks that a team is given and its folder exists and saves compressed backup in /srv/backups
Run: 'sudo ./backup.sh sales280'
 
## cron jobs
30 2 * * * /home/hibba/csc4726-final-2312280/backup.sh sales280 >> /srv/backups/cron.log 2>&1
30 2 * * * /home/hibba/csc4762-final-2312280/backup.sh hr280 >> /srv/backups/cron.log 2>&1
both teams backups run every night at 2:30 am

## real office server
i would keep another copy on google drive
i would use an external hard drive for backups
i would test backups by restoring files
i would use automatic backups to protect office data 
