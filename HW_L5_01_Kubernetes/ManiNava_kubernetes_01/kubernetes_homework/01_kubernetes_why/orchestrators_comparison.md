# Orchestrator Comparison (01.2)

## 1. Kubernetes vs Docker Swarm vs Nomad

| Criterion | Kubernetes | Docker Swarm | HashiCorp Nomad |
|---|---|---|---|
| Scope / workload types | Containers first, but extensible to VMs/custom resources via CRDs | Containers (Docker-native) only | General scheduler: containers, VMs, Java, batch binaries |
| Architecture and setup | Rich control plane (API server, etcd, scheduler, controllers); steeper to operate | Built into Docker Engine; single binary feel, simple cluster bootstrap | Single lightweight binary, server+client; integrates with Consul/Vault |
| Scaling and ecosystem | Proven at very large scale; huge ecosystem (Helm, operators, CNI/CSI, service meshes) | Good for small/medium clusters; smaller ecosystem | Scales well for mixed workloads; smaller container ecosystem than K8s |
| Networking / service discovery | CNI plugins, Services, DNS, NetworkPolicy, Ingress/Gateway | Overlay network and built-in DNS, simpler but less flexible | Integrates with Consul for discovery; CNI for networking |
| Self-healing / rollout | Deployments, ReplicaSets, probes, rolling/blue-green/canary patterns | Service replicas with rolling updates, basic health checks | Deployments with rolling/canary/blue-green, job restart policies |

## 2. Two reasons Kubernetes is popular in industry

1. Ecosystem and portability. Kubernetes is an open, vendor-neutral API that runs
   on every major cloud and on bare metal. The surrounding ecosystem (Helm,
   operators, Prometheus/Grafana, Argo CD, Istio, CNI/CSI plugins) solves real
   production problems, and skills/manifests transfer across providers.

2. Declarative, self-healing operations at scale. You declare desired state
   (YAML) and controllers continuously reconcile it: restarts, rescheduling,
   rolling updates, autoscaling, and rollbacks are built in. This makes large
   fleets manageable by small teams with reproducible, version-controlled config.

## 3. Real scenario: sudden traffic spike

Scenario: an online store's product API normally needs 3 replicas, but a flash
sale drives 10x traffic in minutes.

- Without an orchestrator: the 3 manually-run containers saturate CPU, response
  times climb, and requests start failing. An operator must notice the alert,
  log into hosts, start more `docker run` replicas, and manually register them
  in the load balancer. By the time capacity is added, users have seen errors
  and the sale window is damaged. After the spike the extra containers linger
  (wasting money) until someone removes them.

- With Kubernetes: a HorizontalPodAutoscaler watches CPU/request metrics and
  raises the Deployment from 3 to, say, 15 replicas. The scheduler places new
  Pods on nodes with free capacity (and a cluster autoscaler can add nodes).
  The Service load-balances traffic to Pods that pass readiness probes, so only
  healthy Pods receive requests. When traffic drops, replicas scale back down
  automatically, keeping cost under control.
