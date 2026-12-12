#!/usr/bin/env bash
set -euo pipefail
gh workflow run terraform.yml -f action=destroy
echo "Approve the destroy in Actions, or let the reaper handle it."
