---
title: "[[Docker basics]]"
category: "[[Containerization]]"
moc: "[[AWS containerization]]"
moc_stage: Build
moc_verb: scaffold
tags:
  - "#topic"
  - "#docker"
  - "#containers"
  - "#images"
audience:
  - developer
  - devops-engineer
  - qa-engineer
previous: "[[AWS containers]]"
next: "[[EKS architecture]]"
importance: "5"
urgency: "5"
complexity: "3"
priority: 3.8
status:
  - open
  - close
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - A `Dockerfile` is created in the root of the application's source code repository. This simple text file contains a series of instructions for building the container image, such as specifying a base image (`FROM python:3.9-slim`), copying the source code (`COPY . .`), and installing dependencies (`RUN pip install -r requirements.txt`).
  - The developer runs the `docker build -t my-app .` command. Docker executes the instructions in the `Dockerfile`, creating a container image. This image is a layered, immutable artifact that contains the application and all its dependencies.
  - To run the application locally, the developer uses a `docker-compose.yml` file. This file defines the application service (using the image just built) and any other services it depends on, like a PostgreSQL database. The developer runs `docker-compose up`.
t_step-traceability:
  - The strategic decision is to use a multi-stage build. The first stage installs build-time dependencies and compiles any necessary assets. The second, final stage copies only the application code and its runtime dependencies from the first stage into a clean, minimal base image. This significantly reduces the size of the final image.
  - The challenge is to ensure image tags are meaningful. The team decides on an immutable tagging strategy, where each image is tagged with the Git commit hash (e.g., `my-app:a1b2c3d`) instead of a mutable tag like `latest`. This guarantees that a specific image tag always refers to the exact same build.
  - The dilemma is how to manage local development with dependencies. Docker Compose creates a dedicated network for the services, allowing the application container to connect to the database container using a simple hostname (`postgres`), just like it would in a cloud environment.
t_step-result:
  - A version-controlled, human-readable definition of the application's environment is created.
  - A portable, versioned, and self-contained artifact of the application is created.
  - With a single command, any developer on the team can spin up the entire application stack locally, with all dependencies, in a consistent and reproducible way.
t_summary: Docker is the magic box that solves the age-old problem of "it works on my machine." Imagine a standardized, sealed container that holds your application, its dependencies, and its configuration. This container runs identically anywhere—on your laptop, in a testing environment, or in the cloud. Docker isn't just a tool; it's the foundation of modern software delivery, enabling speed, consistency, and portability.
t_case_of_use: A development team is building a new Python web application. Developers on the team use different operating systems (macOS, Windows, Linux), and they are constantly running into issues with mismatched dependency versions and environment inconsistencies. The goal is to create a standardized development environment and a reliable way to package the application for deployment.
t_context: The primary objective is to eliminate environment inconsistencies and create a portable, reproducible build artifact. The priorities are developer productivity and deployment reliability. The main roadblock is the learning curve for developers who are new to containers. The solution will involve creating a `Dockerfile` to define the application image and using Docker Compose to manage the local development environment.
t_insight: A `Dockerfile` is not just a script; it's a form of living documentation for your application's environment.
t_lesson: The goal of containerization is to create a clean separation between the application (the image) and the environment it runs in (the container runtime).
t_results: The development team eliminated environment-related bugs. New developers can get a full development environment running in minutes, and the same container image built locally is deployed to production, guaranteeing consistency.
t_thought: How can we optimize our Docker images further by using even more minimal base images (like Distroless or Alpine) and by optimizing the layer caching to speed up our build times?
t_element:
  - "[[Dockerfile]] - A text document that contains all the commands a user could call on the command line to assemble an image."
  - "[[Docker Image]] - A lightweight, standalone, executable package of software that includes everything needed to run an application: code, runtime, system tools, system libraries, and settings."
  - "[[Docker Container]] - A runtime instance of a Docker image."
  - "[[Multi-stage builds]] - A feature that allows you to use multiple `FROM` statements in your Dockerfile. It lets you selectively copy artifacts from one stage to another, leaving behind everything you don't want in the final image."
  - "[[Immutable Image Tagging]] - The practice of tagging images with unique, non-reusable identifiers (like a Git commit hash or a semantic version number) instead of mutable tags like `latest`."
t_best_practice:
  - Use a minimal base image (e.g., `python:3.9-slim`, `node:16-alpine`) to reduce the size of your image and its attack surface.
  - Structure your `Dockerfile` to leverage layer caching. Order your instructions from least frequently changing (e.g., installing system dependencies) to most frequently changing (e.g., copying your source code).
t_pitfall:
  - Running your container as the `root` user is a security risk. Use the `USER` instruction in your `Dockerfile` to switch to a non-root user.
  - Don't store secrets (passwords, API keys) in your `Dockerfile` or bake them into your image. Use a mechanism to inject secrets at runtime, such as environment variables or a secrets management tool.
---
#### The Hook (Self-awareness)

summary:: Docker is the magic box that solves the age-old problem of "it works on my machine." Imagine a standardized, sealed container that holds your application, its dependencies, and its configuration. This container runs identically anywhere—on your laptop, in a testing environment, or in the cloud. Docker isn't just a tool; it's the foundation of modern software delivery, enabling speed, consistency, and portability.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A development team is building a new Python web application. Developers on the team use different operating systems (macOS, Windows, Linux), and they are constantly running into issues with mismatched dependency versions and environment inconsistencies. The goal is to create a standardized development environment and a reliable way to package the application for deployment.

context:: The primary objective is to eliminate environment inconsistencies and create a portable, reproducible build artifact. The priorities are developer productivity and deployment reliability. The main roadblock is the learning curve for developers who are new to containers. The solution will involve creating a `Dockerfile` to define the application image and using Docker Compose to manage the local development environment.

Workflow Steps:

  - step-description:: A `Dockerfile` is created in the root of the application's source code repository. This simple text file contains a series of instructions for building the container image, such as specifying a base image (`FROM python:3.9-slim`), copying the source code (`COPY . .`), and installing dependencies (`RUN pip install -r requirements.txt`).
  - step-traceability:: The strategic decision is to use a multi-stage build. The first stage installs build-time dependencies and compiles any necessary assets. The second, final stage copies only the application code and its runtime dependencies from the first stage into a clean, minimal base image. This significantly reduces the size of the final image.
  - step-result:: A version-controlled, human-readable definition of the application's environment is created.

  - step-description:: The developer runs the `docker build -t my-app .` command. Docker executes the instructions in the `Dockerfile`, creating a container image. This image is a layered, immutable artifact that contains the application and all its dependencies.
  - step-traceability:: The challenge is to ensure image tags are meaningful. The team decides on an immutable tagging strategy, where each image is tagged with the Git commit hash (e.g., `my-app:a1b2c3d`) instead of a mutable tag like `latest`. This guarantees that a specific image tag always refers to the exact same build.
  - step-result:: A portable, versioned, and self-contained artifact of the application is created.

  - step-description:: To run the application locally, the developer uses a `docker-compose.yml` file. This file defines the application service (using the image just built) and any other services it depends on, like a PostgreSQL database. The developer runs `docker-compose up`.
  - step-traceability:: The dilemma is how to manage local development with dependencies. Docker Compose creates a dedicated network for the services, allowing the application container to connect to the database container using a simple hostname (`postgres`), just like it would in a cloud environment.
  - step-result:: With a single command, any developer on the team can spin up the entire application stack locally, with all dependencies, in a consistent and reproducible way.

---
#### The Resolution (Strategic Retention)

insight:: A `Dockerfile` is not just a script; it's a form of living documentation for your application's environment.
lesson:: The goal of containerization is to create a clean separation between the application (the image) and the environment it runs in (the container runtime).
results:: The development team eliminated environment-related bugs. New developers can get a full development environment running in minutes, and the same container image built locally is deployed to production, guaranteeing consistency.
thought:: How can we optimize our Docker images further by using even more minimal base images (like Distroless or Alpine) and by optimizing the layer caching to speed up our build times?

---
#### The Toolkit (Knowledge Application)

element:: [[Dockerfile]] - A text document that contains all the commands a user could call on the command line to assemble an image.
element:: [[Docker Image]] - A lightweight, standalone, executable package of software that includes everything needed to run an application: code, runtime, system tools, system libraries, and settings.
element:: [[Docker Container]] - A runtime instance of a Docker image.
element:: [[Multi-stage builds]] - A feature that allows you to use multiple `FROM` statements in your Dockerfile. It lets you selectively copy artifacts from one stage to another, leaving behind everything you don't want in the final image.
element:: [[Immutable Image Tagging]] - The practice of tagging images with unique, non-reusable identifiers (like a Git commit hash or a semantic version number) instead of mutable tags like `latest`.
best_practice:: Use a minimal base image (e.g., `python:3.9-slim`, `node:16-alpine`) to reduce the size of your image and its attack surface.
best_practice:: Structure your `Dockerfile` to leverage layer caching. Order your instructions from least frequently changing (e.g., installing system dependencies) to most frequently changing (e.g., copying your source code).
pitfall:: Running your container as the `root` user is a security risk. Use the `USER` instruction in your `Dockerfile` to switch to a non-root user.
pitfall:: Don't store secrets (passwords, API keys) in your `Dockerfile` or bake them into your image. Use a mechanism to inject secrets at runtime, such as environment variables or a secrets management tool.
