# Problems Before Orchestration (01.1)

## 1. Problems when running applications with only `docker run` (no orchestrator)

1. Manual placement and scaling across machines. With several hosts there is no
   scheduler: an operator must SSH into a host, pick one that has free CPU/RAM,
   remember which ports are already used, and run `docker run` by hand. Scaling
   from 2 to 20 replicas means repeating that work and tracking where each copy
   landed.

2. No automatic recovery from failures. If a container crashes at 3 AM, or a
   whole node loses power, nothing restarts it. The service stays down until a
   human notices, finds a healthy machine, and starts a replacement container
   with the right flags.

3. Risky, downtime-prone deployments. A manual rolling update becomes "stop old
   containers, start new ones" host by host. One forgotten flag, a wrong image
   tag, or starting the new version before stopping the old one on a busy port
   causes an outage; rolling back is another manual pass.

4. No built-in service discovery or load balancing. Containers get ephemeral IPs
   and live on different hosts. Without an orchestrator you must wire up an
   external load balancer, update its backend list on every scale/deploy event,
   and keep health checks in sync yourself.

5. Configuration and secret drift. Environment variables, volume mounts, and
   network settings are passed as long `docker run` flags that differ per host.
   Over time environments diverge, and there is no single declarative source of
   truth for "what should be running".

## 2. What self-healing means in Kubernetes (practical example)

Self-healing means the control plane continuously compares the desired state to
the actual state and takes action to close the gap, without human intervention.

Example: a Deployment declares `replicas: 3` of an nginx Pod. Three Pods run on
two worker nodes. One node's kubelet stops reporting (node crash) and the two
Pods on it disappear. The controller notices only 1 Pod is healthy while 3 are
desired, so the scheduler places 2 replacement Pods on the remaining healthy
node. A user hitting the Service keeps getting responses because healthy Pods
stay behind the load-balancing Service the whole time. Similarly, if a single
container exits with an error, kubelet restarts it on the same node according to
its restart policy.

## 3. Rolling update vs manual deploy (stop all -> run all)

| Aspect | Manual deploy (stop all -> run all) | Rolling update (orchestrated) |
|---|---|---|
| Availability | Full downtime window: old version is gone before new one is ready | Near-zero downtime: new Pods come up before old ones go down |
| Capacity during deploy | Drops to zero, then jumps back | Stays close to desired capacity (maxUnavailable/maxSurge control it) |
| Risk of bad release | 100% of traffic hits the bad version at once | Bad version reaches a small slice first; can be caught early |
| Rollback | Manual: find old image/tag, re-run everything, another outage window | `kubectl rollout undo` (or automatic) restores previous ReplicaSet |
| Verification | Only after full cutover | Health/readiness probes gate each new Pod before it receives traffic |

## 4. Why Docker alone is not enough for production at large scale

- Scale: running and balancing hundreds of replicas across many hosts needs a
  scheduler, not hand-typed `docker run` commands.
- Failures: crashes, bad nodes, and disk-full hosts are routine at scale; without
  automated restart and rescheduling, availability collapses.
- Networking and discovery: stable virtual IPs/DNS, load balancing, and network
  policy across hosts require cluster-level primitives.
- Safe delivery: rolling updates, canarying, rollbacks, and health-gated rollout
  are error-prone to script manually.
- Operations: centralized config/secrets, resource limits, quotas, autoscaling,
  and observability need a declarative control plane. Docker runs containers; it
  does not orchestrate a fleet.
