#!/usr/bin/env bash
# Run on an EC2 Linux instance that you own or are authorized to test.
# Installs stress-ng on Amazon Linux 2023, then runs a bounded 180-second CPU test.

set -euo pipefail

sudo dnf install -y stress-ng

echo "CPU baseline (press q to exit top):"
top

echo "Starting a 180-second CPU stress test..."
stress-ng --cpu "$(nproc)" --timeout 180s &
STRESS_PID=$!

echo "stress-ng PID: ${STRESS_PID}"
echo "Observe CPU usage with: top"
echo "The stress test will stop automatically after 180 seconds."
wait "${STRESS_PID}" || true
echo "CPU stress test finished."
