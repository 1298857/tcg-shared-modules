#! /usr/env/bash -e

# This script sets up and configures a python venv environment
# and refreshes the policy data, so the policy minimizer can run.

SCRIPTPATH="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
VENV_DIR="/tmp/venv"

LOGFILE="/tmp/env_setup.log"
INSTALL_LOCK="/tmp/install.lock"
date &>> $LOGFILE

# Only create the env and refresh data if venv doesn't exist
if [ ! -d "$VENV_DIR" ]; then
    touch $INSTALL_LOCK
    python3.12 -m venv $VENV_DIR &>> $LOGFILE
    source $VENV_DIR/bin/activate &>> $LOGFILE
    python3.12 -m pip install --upgrade pip &>> $LOGFILE
    python3.12 -m pip install -r $SCRIPTPATH/requirements.txt &>> $LOGFILE
    python3.12 $SCRIPTPATH/data-updater.py &>> $LOGFILE

    find $VENV_DIR -type f -wholename "*/policyuniverse/data.json" | while read -r target_file; do
        cp "$target_file" "${target_file}.bak" &>> $LOGFILE
        mv "/tmp/updated-data.json" "$target_file" &>> $LOGFILE
    done
    rm $INSTALL_LOCK
fi

while [ -f $INSTALL_LOCK ]; do
    # Wait some time to ensure the data is updated
    sleep 10
done

jq -n '{"success": "true"}'
exit 0