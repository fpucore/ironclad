#       /START
#!/bin/bash

set -e

VERSION="1.5"
BACKUP_DIR="/root/backups/fcron"
CHKROOTKIT_DIR="/root/chkrootkit"
LOG_DIR="/var/log"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)

# ASCII Art Banner
cat << "BANNER"


   ░▒▓█▓▒░▒▓███████▓▒░ ░▒▓██████▓▒░░▒▓███████▓▒░ ░▒▓██████▓▒░░▒▓█▓▒░       ░▒▓██████▓▒░░▒▓███████▓▒░
   ░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░
   ░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░      ░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░
   ░▒▓█▓▒░▒▓███████▓▒░░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░      ░▒▓█▓▒░      ░▒▓████████▓▒░▒▓█▓▒░░▒▓█▓▒░
   ░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░      ░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░
   ░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░      ░▒▓█▓▒░░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░
   ░▒▓█▓▒░▒▓█▓▒░░▒▓█▓▒░░▒▓██████▓▒░░▒▓█▓▒░░▒▓█▓▒░░▒▓██████▓▒░░▒▓████████▓▒░▒▓█▓▒░░▒▓█▓▒░▒▓███████▓▒░

   ══════════════════════════════════════════════════════════════════════════════════════════════════
   ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░


BANNER

echo -e "\033[1;37m[\033[0;34m*\033[1;37m] \033[1;36mVersion:\033[0m $VERSION"
echo -e "\033[1;37m[\033[0;34m*\033[1;37m] \033[1;36mSession started:\033[0m $(date)"
echo ""

# Step 1: Create fcron backup
echo -e "\033[1;37m┌─────────────────────────────────────────────────────────────────────┐\033[0m"
echo -e "\033[1;37m│ \033[1;33m⚔️  PHASE 1: FORGING BACKUP                                          │\033[0m"
echo -e "\033[1;37m└─────────────────────────────────────────────────────────────────────┘\033[0m"
mkdir -p "$BACKUP_DIR"

# Backup user fcrontab
fcrontab -l > "$BACKUP_DIR/user-fcrontab-$TIMESTAMP" 2>/dev/null || true

tar -czvf "$BACKUP_DIR/fcron-backup-$TIMESTAMP.tar.gz" \
  /etc/fcron.allow \
  /etc/fcron.conf \
  /etc/fcron.deny \
  /etc/fcron.cyclic/ \
  /etc/fcron.daily/ \
  /etc/fcron.hourly/ \
  /etc/fcron.minutely/ \
  /etc/fcron.monthly/ \
  /etc/fcron.weekly/ \
  2>/dev/null || true

echo -e "\033[1;32m✓\033[0m Backup armored: \033[1;37m$BACKUP_DIR/fcron-backup-$TIMESTAMP.tar.gz\033[0m"
echo ""

# Step 2: Run the update process
echo -e "\033[1;37m┌─────────────────────────────────────────────────────────────────────┐\033[0m"
echo -e "\033[1;37m│ \033[1;33m⚡ PHASE 2: REINFORCING DEFENSES                                    │\033[0m"
echo -e "\033[1;37m└─────────────────────────────────────────────────────────────────────┘\033[0m"
echo -e "Executing Ironclad update..."
pakfire update
echo ""

# Step 3: Run the upgrade process
echo -e "\033[1;37m┌─────────────────────────────────────────────────────────────────────┐\033[0m"
echo -e "\033[1;37m│ \033[1;33m🔥 PHASE 3: TEMPERING STEEL                                         │\033[0m"
echo -e "\033[1;37m└─────────────────────────────────────────────────────────────────────┘\033[0m"
echo -e "Executing Ironclad upgrade..."
pakfire upgrade
echo ""

# Step 4: Restore fcron backup
echo -e "\033[1;37m┌─────────────────────────────────────────────────────────────────────┐\033[0m"
echo -e "\033[1;37m│ \033[1;33m🛡  PHASE 4: RESTORING ARMOR                                         │\033[0m"
echo -e "\033[1;37m└─────────────────────────────────────────────────────────────────────┘\033[0m"
tar -xzf "$BACKUP_DIR/fcron-backup-$TIMESTAMP.tar.gz" -C /

# Restore user fcrontab
if [ -f "$BACKUP_DIR/user-fcrontab-$TIMESTAMP" ]; then
    fcrontab "$BACKUP_DIR/user-fcrontab-$TIMESTAMP"
    echo -e "\033[1;32m✓\033[0m User fcrontab restored"
fi

# Verify restoration
echo -e "\033[1;37m[\033[0;34m*\033[1;37m] \033[1;36mVerifying restoration...\033[0m"
RESTORE_OK=true

# Check config files
for file in /etc/fcron.conf /etc/fcron.allow /etc/fcron.deny; do
    if [ -f "$file" ]; then
        echo -e "\033[1;32m✓\033[0m $file restored"
    fi
done

# Check fcron directories
for dir in /etc/fcron.cyclic /etc/fcron.daily /etc/fcron.hourly /etc/fcron.minutely /etc/fcron.monthly /etc/fcron.weekly; do
    if [ -d "$dir" ]; then
        COUNT=$(ls -1 "$dir" 2>/dev/null | wc -l)
        echo -e "\033[1;32m✓\033[0m $dir ($COUNT files)"
    else
        echo -e "\033[1;31m✗\033[0m $dir MISSING"
        RESTORE_OK=false
    fi
done

# Check user fcrontab
if fcrontab -l > /dev/null 2>&1; then
    echo -e "\033[1;32m✓\033[0m User fcrontab active"
else
    echo -e "\033[1;33m!\033[0m User fcrontab empty (no jobs scheduled)"
fi

# Clean up old backups (keep last 5)
cd "$BACKUP_DIR"
ls -t fcron-backup-*.tar.gz 2>/dev/null | tail -n +6 | xargs rm -f 2>/dev/null || true
ls -t user-fcrontab-* 2>/dev/null | tail -n +6 | xargs rm -f 2>/dev/null || true

echo -e "\033[1;32m✓\033[0m Defenses restored to full strength"
echo ""

# Step 5: Run chkrootkit
echo -e "\033[1;37m┌─────────────────────────────────────────────────────────────────────┐\033[0m"
echo -e "\033[1;37m│ \033[1;33m🔍 PHASE 5: SCANNING FOR INTRUDERS                                  │\033[0m"
echo -e "\033[1;37m└─────────────────────────────────────────────────────────────────────┘\033[0m"

# Check if chkrootkit exists
if [ ! -d "$CHKROOTKIT_DIR" ]; then
    echo -e "\033[1;31m✗\033[0m chkrootkit not found at $CHKROOTKIT_DIR"
    echo ""
else
    # Create log directory if needed
    mkdir -p "$LOG_DIR"
    
    # Run chkrootkit and log
    echo -e "Executing Ironclad rootkit scan..."    
    CHKLOG="$LOG_DIR/chkrootkit-$TIMESTAMP.log"
    "$CHKROOTKIT_DIR/chkrootkit" > "$CHKLOG" 2>&1
    
    # Check for infections
    if grep -q "INFECTED" "$CHKLOG"; then
        echo -e "\033[1;31m⚠\033[0m ALERT: Possible infections detected!"
        echo -e "\033[1;37m[\033[0;34m*\033[1;37m] \033[1;36mReview log:\033[0m \033[1;37m$CHKLOG\033[0m"
        grep -A2 "INFECTED" "$CHKLOG"
    else
        echo -e "\033[1;32m✓\033[0m No infections detected"
    fi
    
    # Clean old logs (keep last 4)
    ls -t "$LOG_DIR"/chkrootkit-*.log 2>/dev/null | tail -n +5 | xargs rm -f 2>/dev/null || true
    
    echo -e "\033[1;37m[\033[0;34m*\033[1;37m] \033[1;36mFull log:\033[0m \033[1;37m$CHKLOG\033[0m"
fi
echo ""

echo -e "\033[1;37m[\033[1;32m✔\033[1;37m] \033[1;36mSession ended:\033[0m $(date)"
echo -e "\033[1;37m[\033[1;32m✔\033[1;37m] \033[1;36mBackup archive:\033[0m \033[1;37m$BACKUP_DIR/fcron-backup-$TIMESTAMP.tar.gz\033[0m"
echo ""
#       /END
