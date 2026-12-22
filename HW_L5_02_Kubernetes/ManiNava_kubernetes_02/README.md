# HW_L5_02_Kubernetes - ManiNava

## Structure

ManiNava_kubernetes_02/
  README.md
  commands_history.txt
  final_structure.txt
  kubernetes_homework/
    01_k8s_cluster_setup/   cluster_check.sh, setup_notes.txt + outputs
    02_k8s_pods/            pod_manifest.yaml, pod_ops.sh, pod_notes.txt + outputs
    03_k8s_deployments/     deployment.yaml, deploy_ops.sh, deploy_notes.txt + outputs
    04_k8s_services/        service.yaml, svc_ops.sh, svc_notes.txt + outputs
    05_k8s_config_secrets/  config.yaml, config_ops.sh, config_notes.txt + outputs
    06_k8s_debugging/       debug_ops.sh, debug_notes.txt + outputs

## Prerequisites

- Linux host with kubectl client installed and docker running.
- curl / bash. sudo access only needed to install kind/minikube or kubectl.
- No running Kubernetes cluster is required; scripts fall back to "no cluster"
  messages and still capture real kubectl client output (section 01).

Environment used for the captured outputs: Arch Linux, kubectl v1.37.4 (client
only), Docker 29.9.2. No kind/minikube cluster was running at capture time.

## How to run

Run each script from inside its own directory (scripts cd to their location).

1. Section 01 (k8s client + cluster health, no cluster needed):
   cd kubernetes_homework/01_k8s_cluster_setup && bash cluster_check.sh

2. Section 02 (pod lifecycle):
   cd kubernetes_homework/02_k8s_pods && bash pod_ops.sh

3. Section 03 (deployment rollout/scale):
   cd kubernetes_homework/03_k8s_deployments && bash deploy_ops.sh

4. Section 04 (services):
   cd kubernetes_homework/04_k8s_services && bash svc_ops.sh

5. Section 05 (configmaps + secrets):
   cd kubernetes_homework/05_k8s_config_secrets && bash config_ops.sh

6. Section 06 (debugging):
   cd kubernetes_homework/06_k8s_debugging && bash debug_ops.sh

## Notes

- All scripts use `set -euo pipefail` and gracefully degrade when no cluster
  is reachable (kubectl client version still works).
- With a local cluster (kind create cluster or minikube start), the same
  scripts produce real Kubernetes output.
- Section 06 starts/kills a short port-forward background process.
