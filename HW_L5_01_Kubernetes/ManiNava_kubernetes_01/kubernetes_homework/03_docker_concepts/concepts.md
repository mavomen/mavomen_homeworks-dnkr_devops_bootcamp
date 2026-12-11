# Docker Concepts (03.1)

## 1. VM vs Container (at least 4 criteria)

| Criterion | Virtual Machine (VM) | Container |
|---|---|---|
| What is virtualized | Full hardware: each VM runs its own guest OS kernel on virtualized CPU/RAM/disk via a hypervisor | OS-level: containers share the host kernel and isolate with namespaces/cgroups |
| Size and startup | Large images (GBs), boots like a machine (tens of seconds to minutes) | Small images (MBs), starts a process (milliseconds to seconds) |
| Resource overhead | Higher: a full guest OS per VM consumes RAM/CPU even when idle | Lower: no guest kernel; only the app process and its dependencies run |
| Isolation / security boundary | Stronger isolation (separate kernel) - good for hard multi-tenancy | Weaker boundary than a VM (shared kernel) - relies on kernel isolation features |
| Portability | Portable as VM images, but heavier and tied to hypervisor formats | Highly portable: same image runs anywhere a compatible container runtime exists |

## 2. Image vs Container

- An image is a read-only, layered template (filesystem + metadata like env,
  entrypoint). It is built once and stored/distributed via a registry.
- A container is a running (or stopped) instance of an image: the runtime adds a
  writable layer on top of the image layers and runs the process with isolated
  namespaces/cgroups. One image can produce many independent containers.

## 3. Main components of Docker Engine

- Docker CLI (`docker`): the client users type commands into; it talks to the
  daemon over a REST API (unix socket or TCP).
- Docker daemon (`dockerd`): the long-running server that builds images, manages
  networks/volumes, and orchestrates container lifecycle.
- container runtime (containerd + runc): the lower-level components that actually
  pull/unpack images and create/run container processes using Linux primitives
  (namespaces, cgroups). `dockerd` delegates execution to containerd/runc.
