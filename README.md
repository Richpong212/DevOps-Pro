# DevOps Pro

A practical learning repository for building DevOps skills, from Linux server administration and networking to cloud infrastructure, automated deployments, security, and monitoring.

The project brings together lesson notes, presentation slides, and hands-on exercises. Follow the modules in order to build a foundation, then apply each topic through practical work.

**Current progress:** Linux & Networking contains four lessons and supporting slides. The remaining topics form the learning roadmap; their lesson materials are not yet included.

## Contents

- [Who this is for](#who-this-is-for)
- [Learning roadmap](#learning-roadmap)
- [Getting started](#getting-started)
- [Available lessons](#available-lessons)
- [Practical lab](#practical-lab)
- [Repository structure](#repository-structure)
- [How to use this repository](#how-to-use-this-repository)

## Who this is for

- Beginners learning Linux, networking, and DevOps fundamentals.
- Developers who want to understand how applications are deployed and operated.
- Learners who prefer combining short explanations with terminal exercises.

Start with Linux & Networking if you are new to managing servers. Later modules build toward provisioning infrastructure, deploying applications, and operating them reliably.

## Learning roadmap

| Module | Practical learning goal | Materials |
| --- | --- | --- |
| 1. Linux & Networking | Configure servers, understand networking, secure remote access, and troubleshoot services | Four lessons, slides, and a final lab available |
| 2. Git & GitHub | Manage application source code and collaborate through version control | Planned |
| 3. Containerization | Containerize a real application with Docker | Planned |
| 4. CI/CD | Automate application testing and deployment | Planned |
| 5. Terraform | Define and provision cloud infrastructure as code | Planned |
| 6. AWS Cloud | Build cloud environments | Planned |
| 7. Kubernetes | Deploy and manage containerized applications | Planned |
| 8. GitOps & ArgoCD | Automate Kubernetes deployments from Git | Planned |
| 9. DevSecOps | Secure infrastructure and delivery pipelines | Planned |
| 10. Monitoring | Implement monitoring with Prometheus and Grafana | Planned |
| 11. Production Engineering | Work with backups, databases, DNS, and TLS | Planned; no dedicated directory yet |
| 12. AI for DevOps | Use AI for troubleshooting and automation | Planned |

These goals are outlined in [the original roadmap notes](jotter.md). Planned topics describe the intended direction of the project, rather than features already implemented.

## Getting started

### Read the material

You can read the Markdown lessons directly on GitHub. To keep a local copy, install Git and run:

```sh
git clone https://github.com/Richpong212/DevOps-Pro.git
cd DevOps-Pro
```

Open the folder in your preferred editor and begin with [Lesson 1: Linux Server Foundations](01%20-%20Linux%20%26%20Networking/Lesson%201%3A%20Linux%20Server%20Foundations.md).

There is no application to build or start, and no project dependencies to install. This repository currently contains learning materials.

### Prepare a practice environment

For the Linux exercises, use:

- An Ubuntu or Debian-based Linux virtual machine or test server with `sudo` access, systemd, and a package manager.
- A terminal and an SSH client on your local computer.
- Network access to the practice server for SSH and HTTP exercises.
- A PowerPoint-compatible viewer if you want to read the `.pptx` slides.

The lessons use Linux tools such as `ip`, `ss`, `systemctl`, `journalctl`, and `ufw`. Run those exercises inside the Linux environment when working from macOS or Windows. Some tools and Nginx may need to be installed separately; the repository does not include an automated setup script.

Use a disposable practice machine for firewall, SSH, and service configuration exercises. Verify SSH key access and allow the SSH port before disabling password authentication or enabling the firewall.

## Available lessons

Work through the lessons in this order:

| Lesson | What you will learn | Material |
| --- | --- | --- |
| 1. Linux Server Foundations | Filesystem concepts, least privilege, users, and file permissions | [Notes](01%20-%20Linux%20%26%20Networking/Lesson%201%3A%20Linux%20Server%20Foundations.md) · [Slides](01%20-%20Linux%20%26%20Networking/Lesson%201%20Linux%20Server%20Foundations.pptx) |
| 2. Networking Foundations | IP addresses, ports, DNS, routing, and connectivity checks | [Notes](01%20-%20Linux%20%26%20Networking/lesson%202%3A%20Network%20concept.md) · [Slides](01%20-%20Linux%20%26%20Networking/Lesson%202%20Networking%20Foundations.pptx) |
| 3. Remote Access & Server Security | SSH keys, SSH configuration, and firewall rules | [Notes](01%20-%20Linux%20%26%20Networking/leason%203%3A%20remote%20access.md) · [Slides](01%20-%20Linux%20%26%20Networking/Lesson%203%20Remote%20Access%20%26%20Server%20Security.pptx) |
| 4. Managing Services & Troubleshooting | Service management, logs, resource usage, and diagnosing failures | [Notes and lab](01%20-%20Linux%20%26%20Networking/Lesson%204%3A%20Managing%20Services%20%26%20Troubleshooting.md) · [Slides](01%20-%20Linux%20%26%20Networking/Lesson%204%20Managing%20Services%20%26%20Troubleshooting.pptx) |

## Practical lab

The final Linux & Networking lab combines the lessons into a web server exercise:

1. Create a non-root user with `sudo` access and configure SSH key login.
2. Configure the firewall to allow SSH and HTTP traffic.
3. Install Nginx, enable it at boot, and serve a custom HTML page.
4. Verify the listening port and load the page in a browser.
5. Introduce a configuration error on the practice server, diagnose it with `nginx -t` and service logs, then fix it.

**Completion goal:** a reachable web page, a working service that starts at boot, and an understanding of how to diagnose a failed Nginx configuration.

See [Lesson 4](01%20-%20Linux%20%26%20Networking/Lesson%204%3A%20Managing%20Services%20%26%20Troubleshooting.md) for the lab tasks and troubleshooting commands.

## Repository structure

```text
DevOps-Pro/
├── README.md                    # Project overview and learning guide
├── 01 - Linux & Networking/     # Lesson notes, slides, and images
├── 02 - Git & GitHub/           # Planned module
├── 03 - Containerization/       # Planned module
├── 04 - CI&CD/                  # Planned module
├── 05 - Terraform/              # Planned module
├── AWS Cloud/                  # Planned module
├── Kubernetes/                 # Planned module
├── GitOps & ArgoCD/             # Planned module
├── DevSecOps/                  # Planned module
├── Monitoring/                 # Planned module
├── AI for DevOps/              # Planned module
├── jotter.md                   # Original learning roadmap
└── config.yaml                 # Empty placeholder; no configuration required
```

The planned module directories are currently empty. Git does not track empty directories, so they may not appear in a fresh clone until materials are added.

## How to use this repository

1. Read a lesson to understand its core concepts.
2. Review the accompanying slides where available.
3. Run the commands in your practice environment and inspect their output.
4. Complete the exercises and record what you changed, verified, and troubleshot.
5. Finish the Linux web server lab before moving on to the planned modules as they become available.

To suggest an improvement, open an issue or submit a pull request with a clear explanation. Useful contributions include corrections, clearer examples, and reproducible exercises for the roadmap topics.
