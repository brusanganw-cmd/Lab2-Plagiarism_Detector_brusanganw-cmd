#!/bin/bash
# setup.sh - create folders and log setup

echo "---- Setup started on $(date) ----" >> setup.log

mkdir -p essays reports

echo "Created directories: essays, reports" >> setup.log
echo "Setup complete!" >> setup.log
echo "---- End of log ----" >> setup.log
echo "Setup complete!"