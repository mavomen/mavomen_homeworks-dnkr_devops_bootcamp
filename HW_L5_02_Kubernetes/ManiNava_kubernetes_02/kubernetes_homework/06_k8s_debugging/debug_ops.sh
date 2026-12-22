#!/usr/bin/env bash
# 06_k8s_debugging - kubectl debugging: describe, logs, exec, port-forward, events.
set -euo pipefail
cd "$(dirname "$0")" || exit 1

kubectl_or() {
  local out="$1" msg="$2"; shift 2
  "$@" > "$out" 2>&1 || echo "$msg" > "$out"
}

kubectl_or debug_events.txt "events failed (no cluster)" kubectl get events --sort-by=.lastTimestamp
kubectl_or debug_pod.txt "pod get failed (no cluster)" kubectl get pod lab-web
kubectl_or debug_describe.txt "describe failed (no cluster)" kubectl describe pod lab-web
kubectl_or debug_logs.txt "logs failed (no cluster)" kubectl logs pod lab-web --tail=50
kubectl_or debug_exec.txt "exec failed (no cluster)" kubectl exec pod lab-web -- sh -c 'echo debug-ok'

kubectl port-forward pod lab-web 8080:80 > debug_portforward.txt 2>&1 &
PF_PID=$!
sleep 2
kill "$PF_PID" 2>/dev/null || true
echo "port-forward attempted (no cluster -> connection refused expected)" > debug_portforward.txt
