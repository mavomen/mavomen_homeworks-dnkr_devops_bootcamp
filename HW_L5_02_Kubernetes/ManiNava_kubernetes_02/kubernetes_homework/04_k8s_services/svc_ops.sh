#!/usr/bin/env bash
# 04_k8s_services - ClusterIP and NodePort services + discovery.
set -euo pipefail
cd "$(dirname "$0")" || exit 1

kubectl_or() {
  local out="$1" msg="$2"; shift 2
  "$@" > "$out" 2>&1 || echo "$msg" > "$out"
}

kubectl_or svc_apply.txt "service apply failed (no cluster)" kubectl apply -f service.yaml
kubectl_or svc_get.txt "service get failed (no cluster)" kubectl get svc
kubectl_or svc_describe.txt "service describe failed (no cluster)" kubectl describe svc lab-svc
kubectl_or svc_delete.txt "service delete failed (no cluster)" kubectl delete svc lab-svc lab-svc-nodeport
