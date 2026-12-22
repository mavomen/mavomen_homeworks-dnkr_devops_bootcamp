#!/usr/bin/env bash
# 02_k8s_pods - Pod lifecycle: create, inspect, logs, delete.
set -euo pipefail
cd "$(dirname "$0")" || exit 1

kubectl_or() {
  local out="$1" msg="$2"; shift 2
  "$@" > "$out" 2>&1 || echo "$msg" > "$out"
}

kubectl_or pod_apply.txt "apply failed (no cluster)" kubectl apply -f pod_manifest.yaml
kubectl_or pod_get.txt "pod get failed (no cluster)" kubectl get pod lab-web -o wide
kubectl_or pod_describe.txt "pod describe failed (no cluster)" kubectl describe pod lab-web
kubectl_or pod_logs.txt "pod logs failed (no cluster)" kubectl logs pod lab-web --all-containers
kubectl_or pod_delete.txt "pod delete failed (no cluster)" kubectl delete pod lab-web
