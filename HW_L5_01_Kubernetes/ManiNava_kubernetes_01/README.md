# HW_L5_01_Kubernetes - ManiNava

## Structure

ManiNava_kubernetes_01/
  README.md
  final_structure.txt
  commands_history.txt
  kubernetes_homework/
    01_kubernetes_why/            problems_before_orchestration.md, orchestrators_comparison.md
    02_kubernetes_architecture/   components.md, request_flow.txt, k8s_env_check.sh, setup_notes.txt + outputs
    03_docker_concepts/           concepts.md, docker_check.sh, status_summary.txt + outputs
    04_docker_images/             image_ops.sh, layers_summary.txt + outputs
    05_docker_containers/         container_basics.sh, port_and_exec.sh, exec_vs_attach.txt + outputs
    06_docker_dockerfile/         Dockerfile, app/server.py, build_and_run.sh, dockerfile_notes.txt + outputs
    07_docker_volumes_networks/   volume_demo.sh, network_demo.sh, summary.txt + outputs
    08_docker_compose/            docker-compose.yml, compose_demo.sh, compose_summary.txt, web/index.html + outputs

## Prerequisites

- Linux host with Docker Engine + Docker Compose (v2) installed and the docker service running.
- curl (for the section 02 kubectl client install/check) and bash.
- sudo access only needed for docker install / group membership (not needed if docker already works).
- kubectl client (section 02). No running Kubernetes cluster is required; section 02 is answered with a real
  `kubectl version --client` output and notes on bringing up a local cluster (minikube/kind).

Environment used for the captured outputs: Arch Linux, Docker 29.9.2, Docker Compose v5.6.1, kubectl v1.37.4 (client only).

## How to run

Run each script from inside its own directory (scripts cd to their location where noted).

1. Section 02 (k8s env check, no cluster needed):
   cd kubernetes_homework/02_kubernetes_architecture
   # install kubectl client if missing (example):
   # curl -fsSLo ~/.local/bin/kubectl "https://dl.k8s.io/release/$(curl -fsSL https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
   # chmod +x ~/.local/bin/kubectl
   bash k8s_env_check.sh

2. Section 03 (docker check):
   cd kubernetes_homework/03_docker_concepts && bash docker_check.sh

3. Section 04 (image ops):
   cd kubernetes_homework/04_docker_images && bash image_ops.sh

4. Section 05 (containers):
   cd kubernetes_homework/05_docker_containers && bash container_basics.sh
   cd kubernetes_homework/05_docker_containers && bash port_and_exec.sh

5. Section 06 (dockerfile build/run, serves on :8000):
   cd kubernetes_homework/06_docker_dockerfile && bash build_and_run.sh

6. Section 07 (volumes + networks, serves on :9090 during demo):
   cd kubernetes_homework/07_docker_volumes_networks && bash volume_demo.sh
   cd kubernetes_homework/07_docker_volumes_networks && bash network_demo.sh

7. Section 08 (compose, serves on :8088 during demo):
   cd kubernetes_homework/08_docker_compose && bash compose_demo.sh

## Notes

- All lab containers use the `lab-` prefix and every script stops/removes what it creates.
- Port 9080 (sec 05), 8000 (sec 06), 9090 (sec 07), 8088 (sec 08) must be free when running those demos.
- Section 02 was executed without a live cluster: kubectl client version is real; cluster-info/nodes/readyz
  errors are captured as-is and explained in setup_notes.txt.
- Outputs (*.txt) committed here are real outputs from running the scripts on the environment above.
