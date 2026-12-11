# Kubernetes Cluster Components (02.1)

## Control Plane

| Component | Role | Example |
|---|---|---|
| API Server (`kube-apiserver`) | Front door of the cluster; exposes the Kubernetes API, authenticates/authorizes requests, validates objects, and reads/writes state to etcd. | `kubectl apply -f deployment.yaml` sends a REST request to the API server, which stores the Deployment object. |
| etcd | Consistent, highly available key-value store that holds all cluster state (the source of truth). | After the apply, the Deployment spec and cluster metadata are persisted as keys in etcd. |
| Scheduler (`kube-scheduler`) | Watches for Pods with no assigned node and picks a suitable node based on resources, constraints, and policies. | A new Pod from the Deployment has `nodeName` empty; the scheduler selects `worker-2` because it has free CPU and matches affinity rules. |
| Controller Manager (`kube-controller-manager`) | Runs controllers that reconcile desired vs actual state (Deployment, ReplicaSet, Node, Job controllers, etc.). | The Deployment controller sees the new Deployment and creates a ReplicaSet that requests the desired number of Pods. |

## Node (worker)

| Component | Role | Example |
|---|---|---|
| kubelet | Node agent that ensures containers described in assigned PodSpecs are running and healthy; reports status back to the API server. | kubelet on `worker-2` sees a Pod assigned to it, asks the runtime to pull the image and start the containers, then reports `Ready`. |
| kube-proxy | Maintains network rules (iptables/ipvs/eBPF) so Service virtual IPs route traffic to the right Pods. | A request to a Service `ClusterIP` is forwarded by kube-proxy rules to one of the healthy backend Pod IPs. |
| Container Runtime | The software that actually pulls images and runs containers (containerd, CRI-O); kubelet talks to it via CRI. | containerd pulls `nginx:alpine` and starts the container process inside the Pod sandbox. |
