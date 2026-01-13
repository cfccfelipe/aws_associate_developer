---
title: "[[EKS networking]]"
category: "[[Kubernetes networking]]"
moc: "[[EKS operations]]"
moc_stage: Plan
moc_verb: map
tags:
  - "#topic"
  - "#kubernetes"
  - "#networking"
  - "#vpc-cni"
audience:
  - network-engineer
  - platform-engineer
  - architect
previous: "[[Control vs data]]"
next: "[[EKS storage CSI]]"
importance: "4"
urgency: "4"
complexity: "2"
priority: 3
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - The team first examines how pods get their IPs. The AWS VPC CNI plugin for Kubernetes is installed by default in EKS. This plugin pre-allocates Elastic Network Interfaces (ENIs) to each worker node and assigns a secondary private IP address from the VPC to each pod.
  - To allow internal services to communicate, the team uses the `ClusterIP` service type. When a developer creates a `ClusterIP` service, Kubernetes assigns it a stable, virtual IP address that is only routable inside the cluster. `kube-proxy` on each node programs `iptables` rules to load balance requests from this virtual IP to the healthy pods behind the service.
  - To expose a web application to the internet, the team uses an `Ingress` resource. They install the AWS Load Balancer Controller into the cluster. When a developer creates an `Ingress` object, this controller automatically provisions an Application Load Balancer (ALB) in the VPC.
  - To enforce micro-segmentation, the team implements `NetworkPolicy` resources. A `NetworkPolicy` allows you to define firewall rules at the pod level. For example, they create a policy that states "only pods with the label `app=frontend` can connect to pods with the label `app=backend` on port 5432."
t_step-traceability:
  - "The strategic decision is to use the VPC CNI in its default mode. This gives pods the same networking properties as EC2 instances: a routable IP address within the VPC. This avoids complex overlays and double-NATing, which simplifies troubleshooting and improves performance."
  - The challenge is simple service discovery. By using `ClusterIP`, an application can reach another service using a stable DNS name (e.g., `my-service.my-namespace.svc.cluster.local`) without needing to know the individual pod IP addresses, which are ephemeral.
  - The dilemma is how to manage path-based routing (e.g., `/api` goes to the API service, `/` goes to the web UI service). The `Ingress` resource is designed for this, allowing developers to declaratively define complex HTTP/S routing rules in a single YAML file. The controller translates these rules into ALB listener rules.
  - The system must enforce zero-trust networking. `NetworkPolicy` provides a Kubernetes-native way to do this. The VPC CNI translates these policies into underlying security group rules or other mechanisms to enforce the traffic flow, ensuring that even if a pod is compromised, its blast radius is limited.
t_step-result:
  - Pods are now first-class citizens in the VPC, able to communicate directly with other AWS services and be secured by Security Groups.
  - A reliable mechanism for east-west communication between services within the cluster is established.
  - The web application is securely exposed to the internet with a fully managed, scalable load balancer, without the developer ever leaving the Kubernetes API.
  - A fine-grained, declarative security model is implemented inside the cluster, significantly improving its security posture.
t_summary: Kubernetes networking can seem like a tangled web of virtual IPs, ports, and proxies. But in EKS, it's deeply and elegantly integrated with the AWS VPC, the networking fabric you already know. Imagine every pod getting its own real IP address, just like an EC2 instance, allowing it to be a first-class citizen in your network. This simplifies everything from security to service discovery, making your container network transparent and highly performant.
t_case_of_use: A networking team needs to design a secure and scalable networking model for a new EKS cluster. They need to expose some services to the internet, allow other services to communicate internally, and enforce strict security rules to isolate workloads from each other. The goal is to create a networking design that is both secure and easy for developers to use.
t_context: The primary objective is to understand and leverage the native integration between EKS and the AWS VPC. The priorities are security, performance, and operational simplicity. A key roadblock is the complexity of Kubernetes networking concepts like Services, Ingress, and Network Policies. The solution involves mapping these concepts to familiar AWS constructs like Elastic Load Balancers (ELBs) and Security Groups.
t_insight: EKS networking is not a black box; it's a powerful abstraction layer on top of the AWS VPC constructs you already use.
t_lesson: The AWS Load Balancer Controller is a critical component that acts as the bridge between the Kubernetes `Ingress` API and AWS ALBs/NLBs, enabling declarative management of load balancers.
t_results: The team designed a secure, performant, and easy-to-understand networking model for their EKS cluster, enabling developers to safely expose and connect their services with self-service Kubernetes APIs.
t_thought: How can we leverage Security Groups for Pods to reuse our existing VPC security posture and apply it directly to our Kubernetes workloads for even more granular control?
t_element:
  - "[[AWS VPC CNI Plugin]] - The networking plugin for Kubernetes that enables pods to receive a native IP address from the VPC."
  - "[[Service (ClusterIP, NodePort, LoadBalancer)]] - A Kubernetes resource that provides a stable endpoint (IP and DNS name) for a set of pods. `ClusterIP` is for internal traffic, while `LoadBalancer` provisions a cloud load balancer for external traffic."
  - "[[Ingress]] - A Kubernetes resource that manages external access to services in a cluster, typically HTTP/S. It can provide load balancing, SSL termination, and name-based virtual hosting."
  - "[[AWS Load Balancer Controller]] - A controller that satisfies Kubernetes `Ingress` resources by provisioning Application Load Balancers (ALBs) or Network Load Balancers (NLBs)."
  - "[[NetworkPolicy]] - A Kubernetes resource that specifies how groups of pods are allowed to communicate with each other and with other network endpoints."
t_best_practice:
  - Dedicate specific, non-overlapping CIDR blocks in your VPC for your EKS cluster to avoid IP exhaustion and simplify firewall rules.
  - Use `NetworkPolicy` to establish a "deny-by-default" security posture for your cluster, where you explicitly whitelist the traffic flows that are allowed between your services.
t_pitfall:
  - A common issue is IP address exhaustion in the VPC subnets used for pods. Carefully plan your VPC CIDR ranges and consider using the CNI's custom networking feature to assign pod IPs from a secondary CIDR block.
  - Don't use `NodePort` services for production workloads that need to be exposed externally. They are difficult to manage and don't provide the scalability, health checking, and SSL termination features of a proper load balancer provisioned via an `Ingress` or a `LoadBalancer` service.
---
#### The Hook (Self-awareness)

summary:: Kubernetes networking can seem like a tangled web of virtual IPs, ports, and proxies. But in EKS, it's deeply and elegantly integrated with the AWS VPC, the networking fabric you already know. Imagine every pod getting its own real IP address, just like an EC2 instance, allowing it to be a first-class citizen in your network. This simplifies everything from security to service discovery, making your container network transparent and highly performant.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A networking team needs to design a secure and scalable networking model for a new EKS cluster. They need to expose some services to the internet, allow other services to communicate internally, and enforce strict security rules to isolate workloads from each other. The goal is to create a networking design that is both secure and easy for developers to use.

context:: The primary objective is to understand and leverage the native integration between EKS and the AWS VPC. The priorities are security, performance, and operational simplicity. A key roadblock is the complexity of Kubernetes networking concepts like Services, Ingress, and Network Policies. The solution involves mapping these concepts to familiar AWS constructs like Elastic Load Balancers (ELBs) and Security Groups.

Workflow Steps:

  - step-description:: The team first examines how pods get their IPs. The AWS VPC CNI plugin for Kubernetes is installed by default in EKS. This plugin pre-allocates Elastic Network Interfaces (ENIs) to each worker node and assigns a secondary private IP address from the VPC to each pod. 
  - step-traceability:: The strategic decision is to use the VPC CNI in its default mode. This gives pods the same networking properties as EC2 instances: a routable IP address within the VPC. This avoids complex overlays and double-NATing, which simplifies troubleshooting and improves performance.
  - step-result:: Pods are now first-class citizens in the VPC, able to communicate directly with other AWS services and be secured by Security Groups.

  - step-description:: To allow internal services to communicate, the team uses the `ClusterIP` service type. When a developer creates a `ClusterIP` service, Kubernetes assigns it a stable, virtual IP address that is only routable inside the cluster. `kube-proxy` on each node programs `iptables` rules to load balance requests from this virtual IP to the healthy pods behind the service.
  - step-traceability:: The challenge is simple service discovery. By using `ClusterIP`, an application can reach another service using a stable DNS name (e.g., `my-service.my-namespace.svc.cluster.local`) without needing to know the individual pod IP addresses, which are ephemeral.
  - step-result:: A reliable mechanism for east-west communication between services within the cluster is established.

  - step-description:: To expose a web application to the internet, the team uses an `Ingress` resource. They install the AWS Load Balancer Controller into the cluster. When a developer creates an `Ingress` object, this controller automatically provisions an Application Load Balancer (ALB) in the VPC.
  - step-traceability:: The dilemma is how to manage path-based routing (e.g., `/api` goes to the API service, `/` goes to the web UI service). The `Ingress` resource is designed for this, allowing developers to declaratively define complex HTTP/S routing rules in a single YAML file. The controller translates these rules into ALB listener rules.
  - step-result:: The web application is securely exposed to the internet with a fully managed, scalable load balancer, without the developer ever leaving the Kubernetes API.

  - step-description:: To enforce micro-segmentation, the team implements `NetworkPolicy` resources. A `NetworkPolicy` allows you to define firewall rules at the pod level. For example, they create a policy that states "only pods with the label `app=frontend` can connect to pods with the label `app=backend` on port 5432."
  - step-traceability:: The system must enforce zero-trust networking. `NetworkPolicy` provides a Kubernetes-native way to do this. The VPC CNI translates these policies into underlying security group rules or other mechanisms to enforce the traffic flow, ensuring that even if a pod is compromised, its blast radius is limited.
  - step-result:: A fine-grained, declarative security model is implemented inside the cluster, significantly improving its security posture.

---
#### The Resolution (Strategic Retention)

insight:: EKS networking is not a black box; it's a powerful abstraction layer on top of the AWS VPC constructs you already use.
lesson:: The AWS Load Balancer Controller is a critical component that acts as the bridge between the Kubernetes `Ingress` API and AWS ALBs/NLBs, enabling declarative management of load balancers.
results:: The team designed a secure, performant, and easy-to-understand networking model for their EKS cluster, enabling developers to safely expose and connect their services with self-service Kubernetes APIs.
thought:: How can we leverage Security Groups for Pods to reuse our existing VPC security posture and apply it directly to our Kubernetes workloads for even more granular control?

---
#### The Toolkit (Knowledge Application)

element:: [[AWS VPC CNI Plugin]] - The networking plugin for Kubernetes that enables pods to receive a native IP address from the VPC.
element:: [[Service (ClusterIP, NodePort, LoadBalancer)]] - A Kubernetes resource that provides a stable endpoint (IP and DNS name) for a set of pods. `ClusterIP` is for internal traffic, while `LoadBalancer` provisions a cloud load balancer for external traffic.
element:: [[Ingress]] - A Kubernetes resource that manages external access to services in a cluster, typically HTTP/S. It can provide load balancing, SSL termination, and name-based virtual hosting.
element:: [[AWS Load Balancer Controller]] - A controller that satisfies Kubernetes `Ingress` resources by provisioning Application Load Balancers (ALBs) or Network Load Balancers (NLBs).
element:: [[NetworkPolicy]] - A Kubernetes resource that specifies how groups of pods are allowed to communicate with each other and with other network endpoints.
best_practice:: Dedicate specific, non-overlapping CIDR blocks in your VPC for your EKS cluster to avoid IP exhaustion and simplify firewall rules.
best_practice:: Use `NetworkPolicy` to establish a "deny-by-default" security posture for your cluster, where you explicitly whitelist the traffic flows that are allowed between your services.
pitfall:: A common issue is IP address exhaustion in the VPC subnets used for pods. Carefully plan your VPC CIDR ranges and consider using the CNI's custom networking feature to assign pod IPs from a secondary CIDR block.
pitfall:: Don't use `NodePort` services for production workloads that need to be exposed externally. They are difficult to manage and don't provide the scalability, health checking, and SSL termination features of a proper load balancer provisioned via an `Ingress` or a `LoadBalancer` service.
