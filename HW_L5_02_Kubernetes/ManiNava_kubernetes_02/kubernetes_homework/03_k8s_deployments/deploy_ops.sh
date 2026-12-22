#!/usr/bin/env bash
# 03_k8s_deployments - Deployment rollout, scale, and revision.
set -euo pipefail
cd "$(dirname "$0")" || exit 1

kubectl_or() {
  local out="$1" msg="$2"; shift 2
  "$@" > "$out" 2>&1 || echo "$msg" > "$out"
}

kubectl_or deploy_apply.txt "apply failed (no cluster)" kubectl apply -f deployment.yaml
kubectl_or deploy_get.txt "deployment get failed (no cluster)" kubectl get deployment lab-deploy -o wide
kubectl_or deploy_rollout.txt "rollout status failed (no cluster)" kubectl rollout status deployment/lab-deploy --timeout=30s
kubectl_or deploy_scale.txt "scale failed (no cluster)" kubectl scale deployment/lab-deploy --replicas=3
kubectl_or deploy_history.txt "rollout history failed (no cluster)" kubectl rollout history deployment/lab-deploy
kubectl_or deploy_delete.txt "deployment delete failed (no cluster)" kubectl delete deployment lab-deploy
