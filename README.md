# 🐳 Inception

> *A deep dive into DevOps. Building a complete, containerized infrastructure from the ground up at 1337 Coding School.*

## 💡 About The Project

`Inception` is a system administration project that introduces Docker and container orchestration. The goal is to set up a small, fully functional infrastructure on a virtual machine using `docker-compose`. 

The catch that makes this project uniquely challenging: **No pre-built images are allowed**. 
We cannot simply pull `nginx:latest` or `wordpress:latest`. Instead, every single container must be built from scratch using a bare-bones Alpine or Debian base image. This forces a deep understanding of how system services are installed, configured, and managed via bash scripts before the container starts.

> **Note on Timeline:** I completed this project roughly 6 months ago as I transitioned into the System Administration and DevOps branch of the curriculum. I am archiving it here on my new GitHub profile to showcase my understanding of containerization and backend infrastructure.

## 🏗️ Architecture & Infrastructure

The project requires a specific, isolated network architecture orchestrated by `docker-compose.yml`. All services must run in separate, dedicated containers:

* **NGINX Container:** Acts as the sole entry point to the infrastructure. It is strictly configured to only accept secure connections over TLSv1.2 or TLSv1.3 on port 443.
* **WordPress + php-fpm Container:** Handles the backend logic and serves the website content. It communicates with NGINX via port 9000.
* **MariaDB Container:** The database handling all WordPress data. It is completely isolated from the outside world and only communicates with the WordPress container.
* **Docker Volumes:** Two separate persistent volumes are created:
  1. One for the WordPress database (MariaDB data).
  2. One for the WordPress website files.
* **Docker Network:** A custom bridge network that allows the containers to discover and communicate with each other using their container names as hostnames.

## 🧠 Key Concepts Learned

* **Docker & Dockerfiles:** Writing custom `Dockerfile` scripts to install dependencies, expose ports, and define `ENTRYPOINT` scripts that configure services at runtime.
* **Docker Compose:** Managing multi-container environments, defining dependencies (`depends_on`), networks, and volume mounts.
* **System Administration:** Configuring NGINX server blocks, setting up FastCGI routing for PHP, and securing a MariaDB instance without interactive prompts.
* **Security & SSL/TLS:** Generating self-signed certificates and enforcing HTTPS.
* **Persistence:** Understanding how Docker handles data storage and ensuring databases survive container destruction.

## 🚀 Getting Started

### Prerequisites
* A Linux host (or VM)
* `docker` and `docker-compose` installed
* `make`

