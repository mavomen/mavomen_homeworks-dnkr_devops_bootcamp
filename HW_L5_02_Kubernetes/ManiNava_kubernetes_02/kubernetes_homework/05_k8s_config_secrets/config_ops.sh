#!/usr/bin/env bash
# 05_k8s_config_secrets - ConfigMaps and Secrets.
set -euo pipefail
cd "$(dirname "$0")" || exit 1

kubectl_or() {
  local out="$1" msg="$2"; shift 2
  "$@" > "$out" 2>&1 || echo "$msg" > "$out"
}

kubectl_or config_apply.txt "config apply failed (no cluster)" kubectl apply -f config.yaml
kubectl_or config_get.yaml "configmap get failed (no cluster)" kubectl get configmap lab-config -o yaml
kubectl_or secret_get.yaml "secret get failed (no cluster)" kubectl get secret lab-secret -o yaml
kubectl_or config_delete.txt "configmap delete failed (no cluster)" kubectl delete configmap lab-config
kubectl_or secret_delete.txt "secret delete failed (no cluster)" kubectl delete secret lab-secret
