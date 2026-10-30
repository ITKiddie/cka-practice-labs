#!/usr/bin/env bash
# Deletes what scenario 6 creates, plus the high-priority class that the
# question asks you to create, so the scenario can be repeated.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../../lib/common.sh"
require_cluster

delete_ns priority
kubectl delete priorityclass highest-user-priority high-priority --ignore-not-found >/dev/null
