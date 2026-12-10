# Kubernetes (k8s)

An open source container orchestration platform that automate
the deployments, scaling and managing containerize applications.
So in principle we use k8s to manage our docker container so we have easy way to scale and manage container instead like we will be using docker compose.

## 1. Core Concept

### The Code

Imagine You want to ship a package to Africa.

The first thing you would need is your goods, like electronics goods... Now, this is our code base in terms of software. So since we want to ship or deploy our code, let imagine we want people in Africa or Europe to see our application, we would need to program the application and then make it ready for shipping just like you would need to buy all your electronic goods to ship.

### The Container (Docker):

So once you have your goods, you can't just ship it without packagin.. You need to put items in a box. So that is where docker comes in. This is the standard shipping box... There are many container tools out there but the most common one will be thinking about is Docker. So with docker we can package everything we need for application to run like the dependencies, runtime and libraries

### The Pod:

The Small cargo barge. So In k8s a pod is the smallest deployable unit. A pod can usally holds one container and also at times it can have a few relateable ones.

### The Worker Node:

This is the cargo ship. A node is basically your computer, a server, virtual machine that can run your pods.

### The Cluster:

This is a group of ship under one company... In k8s The cluster is the group of nodes working together under a system.

### The Control Plane (Master Node):

This is the control tower. Basically going to control the flow of traffic, monitor ship health. In k8s the control plane is the brain of the system.

## 2. Architecture: What's Under the Hood?

There are two main division in a k8s cluster.

### The Control Plane (The Brain)

- Kube-api server.
  This is the central hub that everything goes through by communicating through the API server.

- ETCD:
  This is a secure data storage for the cluster in key-value store. it is responsible for storing of the cluster state.

- kube-scheduler:
  This looks at newly created pods and decided which worker node has enough resource to host them else, unless the newly created pod is to be placed on a specific worker node.

- kube-controller-manager:
  its duty is to ensure that the desired cluster state matches with the cluster state. For instance if we deploy a pod and it crashes, kube-controller-maager, help spin up a newer one.

### The Worker Nodes (The Muscle)

- Kubelet:
  The general captain. This get information from control plane, and esnures that containers are running inside their assigned pods. And it runs as an agent on each node.

- Kube-Proxy
  This is responsible of handling network traffic to and from the nodes.

- Container Runtime:
  This is the engine that actually execute containers like containerd or Docker.

### 3. Key Objects You Need to Know

You manage k8s by creating a declarative yaml files. You are basically going to say what you desire and k8s will make it happen.

- Deployments:
  This defines how many identical copies called replicas of a pod you want running. If one pod dies the deployment will automatically replace them.

- Services:
  Gives your Pods a stable IP address and balances traffic across them. (Pods are temporary and change IPs often, so Services fix this).

- Ingress:
  The smart front door. It manages external access to the services, acting like a reverse proxy/load balancer with routing rules.

- ConfigMaps & Secrets:
  Separate configuration parameters and sensitive passwords/keys from your container image
