#!/usr/bin/env bash
# 01_k8s_cluster_setup - kubectl client checks + local cluster setup notes.
set -euo pipefail
cd "$(dirname "$0")" || exit 1

kubectl_or() {
  local out="$1" msg="$2"; shift 2
  "$@" > "$out" 2>&1 || echo "$msg" > "$out"
}

kubectl_or kubectl_version.txt "kubectl not installed" kubectl version --client
kubectl_or cluster_info.txt "no cluster reachable (start kind/minikube first)" kubectl cluster-info
kubectl_or nodes.txt "no nodes available (no cluster)" kubectl get nodes -o wide
kubectl_or readyz.txt "readyz check failed (no cluster)" kubectl get --raw='/readyz'
kubectl_or namespaces.txt "no namespaces available (no cluster)" kubectl get namespaces
