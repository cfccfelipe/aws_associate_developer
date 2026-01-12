---
title: "[[Lambda packaging options]]"
category: "[[Serverless runtime]]"
moc: "[[Serverless operations]]"
moc_stage: Build
moc_verb: package
tags:
  - "#topic"
  - "#lambda"
  - "#packaging"
  - "#serverless"
audience:
  - developers
  - cloudarchitects
  - devopsengineers
previous: "[[CDK and opsworks contrast]]"
next: "[[CICD Orchestration]]"
importance: "4"
urgency: "4"
complexity: "3"
priority: "3.67"
status: open
phase: draft
version: 0.1
last_review: 2025-11-23
created_date: 2025-11-23
created_time: 16:18
t_summary: "Lambda packaging options determine how code and dependencies are delivered. Like choosing between a backpack or a shipping container, zip archives and container images offer different trade-offs. Reflect: do your current functions optimize package size and dependency management?"
t_case_of_use: A data analytics team must deploy Lambda functions with native libraries. Current zip packaging causes compatibility issues. They must evaluate packaging options within one sprint. How can zip archives, layers, and container images improve deployment?
t_context: "Current setup uses large zip archives with bundled dependencies. Risks: slow deployments, compatibility errors, poor observability. Stakeholders: developers, DevOps engineers, architects. Tools: SAM build, Lambda layers, container images, extensions. Goal: efficient, compatible, observable packaging."
t_step_description:
  - Use zip archives for lightweight functions.
  - Apply Lambda layers for shared dependencies.
  - Package functions as container images for native libraries.
  - Use SAM build --use-container for native builds.
  - Leverage extensions for secret retrieval and telemetry.
t_step_traceability:
  - Minimizes package size and speeds deployment.
  - Separates libraries from function code.
  - Bundles runtime and dependencies in Docker images.
  - Ensures compatibility with Lambda runtime environment.
  - Adds observability and governance features.
t_step_result:
  - Efficient runtime delivery.
  - Reduced duplication and easier updates.
  - Compatibility with Amazon Linux.
  - Reliable deployments.
  - Enhanced runtime visibility.
t_insight:
  - Zip archives suit lightweight functions.
  - Layers reduce duplication.
t_lessons:
  - Container images improve native compatibility.
  - Extensions add observability.
  - SAM build ensures runtime alignment.
t_thought:
  - Which functions benefit most from container packaging?
  - How can layers simplify dependency management?
  - What extensions improve observability in your workloads?
t_element:
  - "[[Zip archives]] - Lightweight packaging."
  - "[[Lambda layers]] - Shared dependencies."
  - "[[Container images]] - Native compatibility."
  - "[[SAM build --use-container]] - Native builds."
  - "[[Extensions]] - Secrets and telemetry."
t_best_practice:
  - Use zip archives for small functions.
  - Apply layers for shared libraries.
  - Package native libraries in containers.
  - Build with SAM for compatibility.
  - Add extensions for observability.
t_results: Efficient, compatible, observable Lambda deployments.
t_pitfall:
  - Avoid bloated zip archives; deployments slow.
  - Do not ignore layers; duplication grows.
  - Avoid neglecting observability; governance gaps persist.
---
#### The Hook (Self-awareness)

summary:: Lambda packaging options determine how code and dependencies are delivered. Like choosing between a backpack or a shipping container, zip archives and container images offer different trade-offs. Reflect: do your current functions optimize package size and dependency management?

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A data analytics team must deploy Lambda functions with native libraries. Current zip packaging causes compatibility issues. They must evaluate packaging options within one sprint. How can zip archives, layers, and container images improve deployment?

context:: Current setup uses large zip archives with bundled dependencies. Risks: slow deployments, compatibility errors, poor observability. Stakeholders: developers, DevOps engineers, architects. Tools: SAM build, Lambda layers, container images, extensions. Goal: efficient, compatible, observable packaging.

**Workflow Steps:**

step_description:: Use zip archives for lightweight functions.  
step_traceability:: Minimizes package size and speeds deployment.  
step_result:: Efficient runtime delivery.

step_description:: Apply Lambda layers for shared dependencies.  
step_traceability:: Separates libraries from function code.  
step_result:: Reduced duplication and easier updates.

step_description:: Package functions as container images for native libraries.  
step_traceability:: Bundles runtime and dependencies in Docker images.  
step_result:: Compatibility with Amazon Linux.

step_description:: Use SAM build --use-container for native builds.  
step_traceability:: Ensures compatibility with Lambda runtime environment.  
step_result:: Reliable deployments.

step_description:: Leverage extensions for secret retrieval and telemetry.  
step_traceability:: Adds observability and governance features.  
step_result:: Enhanced runtime visibility.

---
#### The Resolution (Strategic Retention)

insight:: Zip archives suit lightweight functions.  
insight:: Layers reduce duplication.  
lessons:: Container images improve native compatibility.  
lessons:: Extensions add observability.  
lessons:: SAM build ensures runtime alignment.

thought:: Which functions benefit most from container packaging?  
thought:: How can layers simplify dependency management?  
thought:: What extensions improve observability in your workloads?

---
#### The Toolkit (Knowledge Application)

element:: [[Zip archives]] - Lightweight packaging.  
element:: [[Lambda layers]] - Shared dependencies.  
element:: [[Container images]] - Native compatibility.  
element:: [[SAM build --use-container]] - Native builds.  
element:: [[Extensions]] - Secrets and telemetry.

best_practice:: Use zip archives for small functions.  
best_practice:: Apply layers for shared libraries.  
best_practice:: Package native libraries in containers.  
best_practice:: Build with SAM for compatibility.  
best_practice:: Add extensions for observability.

results:: Efficient, compatible, observable Lambda deployments.  
pitfall:: Avoid bloated zip archives; deployments slow.  
pitfall:: Do not ignore layers; duplication grows.  
pitfall:: Avoid neglecting observability; governance gaps persist.

---
