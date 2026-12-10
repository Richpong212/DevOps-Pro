# Containerization

Now we are going to teach the continzeration for the richpong farms...

here is my raw content, validate it, and come up with the content..

When we talk about containerizarion, know that its not rocket science. its just the process to package your applications.

So if we want to deploy app, the old way used to be deploy a bare metal server.. meaning using a computer hardware as a server to deploy the application, then we moved to virtualization... This also mean, using virtualizations software to deploy application.

---

give some of the history here

---

These days, its way easier to deploy your applications as a container. So with containers, we can run multiples containers on the same computer sharing the same hardware. So we can deploy many applications into containers, but what is even container. When we talk about containers, what comes to mind is docker.

so there are other can also do the same job as docker by containerizing an application, systems like podman, containerd, lxc...

Who made docker: so docker was born by a guy called, Solomon Hykes in a attempt to build a PaaS = platform as a service for his firm dotCloud.

The main job of docker is to build your application code, runtime and all dependencies into a single unit, called container. So all this means it that, when you build your application, you can just package into a container so that it can run on multiple environments.

Advantages of using Docker.

- Get consistent Environment. This ensure that our application configuaration is the same accross different environment, like we have for dev, staging, and production.
- Portability: So the ability to move your application from your computer to another computer is very important.
- Rapid Deployment: so when you use docker going to market becomes very quick.
  You can package the applicate and promote it through all the various stages in your environment
- Dependecy Isolation: so you can run different versions of your application without any conflicting issue because each container runs as a standalone.

Docker Containers vs. Traditional Virtual Machines

## Docker

shares host OS kernel in terms of architecture.
Size of a dockert container is very small usually MBs
Startup Time is usually millisenconds
Effiecy for docker is very high density - meaning you can run many applications on one laptop

## Traditional Virtual Machines

This requires the full guest OS per VM. So you can have one VM per machines. You need 100 machines for 100 applications
Size requirement is very high because you need GBs per a computer
Startup Time, needs minutes to boot up the OS.
Efficiency is very heavy - meaning if you need 10 applications you need 10 vms on 10 machines

## Installing Docker on Our System

Visit the official Docker website to install Docker Desktop:

`https://www.docker.com/products/docker-desktop/`

Download the Docker version for your system. In our case, we will download Docker Desktop for Mac.

After the download is complete, open Docker Desktop and follow the setup wizard. Docker may prompt you to create a Docker account or log in with an existing account.

When setup is complete, you should see the Docker Desktop dashboard. At this point Docker is installed, and we can run Docker commands on our system.

## Working with Docker

#### Core Concepts:

- Dockerfile: A document that contains all the instructions Docker needs to build your software image.
- Image: A template that packages your application code, runtime, libraries, and dependencies.
- Container: A runnable instance of your application image. It runs independently from your host operating system.
- Docker Hub: A registry where you can push and pull Docker images. There are several other registries too, including GitHub Container Registry, AWS ECR, and more.

### Essential Docker commands

`docker pull nginx` - Downloads the Nginx image from Docker Hub onto your computer.

`docker images` - Lists all Docker images on your computer.

`docker rmi nginx` - Removes an image from your computer. You can use the image name or image ID.

### Running and Managing Containers

- `docker run -p 8080:80 --name my_nginx_container -d nginx` - Creates and starts a container in the background with `-d`. We assign a custom name with `--name`, and we map our computer's port `8080` to the container's port `80` with `-p`.

- `docker ps` - Shows all running Docker containers.
- `docker ps -a` - Shows all containers, including stopped containers.
- `docker logs <container id>` - Shows the logs for a container.
- `docker stop <container id>` - Stops a running container.
- `docker rm <container name or id>` - Removes a stopped container safely from the system.
- `docker exec -it <container id or name> sh` - Opens a shell inside a specific container so we can inspect it or make changes.

These are tasks you will be expected to understand as a DevOps engineer, especially when working on side projects. Production-grade work is different, and we will deal with that later.

You need to understand these basic concepts because everything else is built on top of them.

- `docker image prune -a -f` - Removes unused images and helps clean up space on your computer.
- `docker volume prune -f` - Removes unused Docker volumes.

### Containerizing an Application

```dockerfile
# ==========================================
# BASIC DOCKERFILE
# Runs the application directly with Node/Vite
# Good for learning and development
# ==========================================

# Start from a lightweight Node.js image
FROM node:22-alpine

# Set the working directory inside the container
# All following commands will run from /app
WORKDIR /app

# Copy package files first
# This helps Docker cache dependency installation
COPY package*.json ./

# Install application dependencies
RUN npm install

# Copy the rest of the application source code
# into the container
COPY . .

# Tell Docker that the application is expected
# to listen on port 8080 inside the container
# Note: EXPOSE does not actually change the app port
EXPOSE 8080

# Start the application
# In our case, npm start runs the Vite development server
CMD ["npm", "start"]
```

## Build the image from the Dockerfile

We need to turn our Dockerfile into an executable image by running this command:

`docker build -t this-new-app -f Docker.frontend .`

Make sure you are in the correct folder before running this command. In our case, we will use the client side of our application.

### Run the newly build application image

`docker run -p 3010:3000 -d this-new-app`

---

## Docker Compose

So we use docker compose to handle the building and running of multiple docker containers. So typically a fullstack application needs database, redis, client, and backend. so we will use docker compose to manage all this applications together

## Understanding Volumes

Containers usually lives short called ephemeral. Meaning containers can crash or be recreated and without volume, all your application data would be lost forever
so what volumes in docker compose does is to map a volume in your container to your local computer, so the data would be saved on your computer and if app crashes or restart, it can have access to the shared volume.

We have 2 main volume types:
Name Volumes - this is managed by docker and good for production used cases
Bind Mounts - this is used for development, whenever something changes in our code files we want the change to take place in our container.

## Understanding Networking

The default actions of docker is to isolate everything. Docker compose will automatically create a private network for your project

Two things to bare in mind
Automatic DNS: So containers on your network can talk together by using their service names as web address .ie. URL

Security: You can ensure that you do not expose databse and backend to the public network but your client facing application can be exposed to the external public.

## Understanding YAML file before Dcoker Compose

YAML - is a human readable format used for configurations like we will be using for the docker compose file.

### Core Rules of YAML Syntax

- Case Sensitive: so if you you have any typos in your yaml file it is not going to work. So for docker compose we have "service" if you type "Service" with capital "S" this is not going to work.
- Indentation is Key - Usually we have 2 or 4 ident spaces. Items with the same indentation level belongs to the same parent item.

### YAML file key components

1. Key Value pair (scalars) - What does this mean, this is basically mapping a property name to a value `container_name: web-app-backend` in this case container_name=key and web-app-backend=value
2. List(Sequences) - So is also a way to list things like an array of items.. But with list we have two ways to write it

- Block Style (Using Dashes) - my prefered way to list items, it is easier to read. example

```yaml
networks:
  - backend
  - frontend
```

- Flow Style (Inline Array): This is written in a square bracket
  example:

```yaml
networks: ["backend", "frontend"]
```

3. Dictionaries / Maps (Nested Objects)
   Objects group multiple keys under a single parent key. You create this structure by indenting the sub-properties underneath the main key.

```yaml
build:
  context: ./backend
  dockerfile: Dockerfile.backend
```

4. Comments
   Any text following a hash symbol (`#`) is a comment. Docker ignores these lines, making them perfect for adding notes to your code.

```yaml
## DATABASE ##
# This volume keeps my database safe
```

5. Lets read the structure of how our docker compose is going to be

```yaml
services: # 1. Parent Dictionary (Root object containing all containers)
  backend: # 2. Sub-Dictionary (The unique ID name for this specific container service)
    container_name: web # 3. Key-Value Pair (Giving the container a custom name)
    build: # 4. Nested Dictionary (Telling Docker how to compile the code)
      context: ./backend # 5. Key-Value Pair (Where to find the source code files)
      dockerfile: Docker # 6. Key-Value Pair (The specific file name containing instructions)
    ports: # 7. List Parent (Opening network ports to the outside host)
      - "5005:5005" # 8. List Item (The mapped network port string value)
```

## Setting up a Docker Compose

to create a docker compose file, you need a file that should be name like this `docker-compose.yml`

```yaml
services:
  ##DATABASE##
  database:
    container_name: webappsetupDatab
    restart: unless-stopped
    build:
      context: ./database
      dockerfile: Dockerfile.database
      tags:
        - webappsetup:latest
    env_file:
      - ./database/.env
    ports:
      - "5432:5432"
    volumes:
      - pgdata:/var/lib/postgresql/data

  ##FRONTEND##
  frontend:
    depends_on:
      - backend
    container_name: frontend
    build:
      context: ./frontend
      dockerfile: Dockerfile.frontend
      tags:
        - frontend:latest
    ports:
      - "3020:80"
    volumes:
      - ./frontend:/frontend
    env_file:
      - ./frontend/.env
    networks:
      - frontend
      - backend

  ##BACKEND##
  backend:
    depends_on:
      - memcached
    container_name: web-app-setup-backend
    build:
      context: ./backend
      dockerfile: Dockerfile.backend
      tags:
        - backend:latest
    ports:
      - "5004:5004"
    volumes:
      - ./backend:/backend
    env_file:
      - ./backend/.production.env
    networks:
      - backend
      - frontend
      - memcached

  ##MEMCACHED##
  memcached:
    image: memcached:latest
    container_name: memcached
    restart: always
    ports:
      - "11211:11211"
    networks:
      - backend
      - memcached

##network##
networks:
  backend:
    driver: bridge
  frontend:
    driver: bridge
  memcached:
    driver: bridge

##volumes##
volumes:
  pgdata:
```

### docker compose commands

- docker compose up <Service name> - this will start an app. and if you add (-d) it will start in the background
- docker compose ps: Lists the running status of all containers managed by this specific Compose file.
- docker compose logs -f: Streams live console logs from all containers simultaneously.
- docker compose stop: Pauses your application containers without deleting data.
- docker compose down: Shuts down containers and safely removes the internal project networks.
- docker compose down -v: Shuts down everything and permanently deletes the named volumes (wiping the database clean).
- docker compose up -d --no-deps frontend - run the command to start a docker container without depending on another service

### Multi-Stage Build of Docker file for real world application

```yaml
# ==========================================
# STAGE 1: BUILDER
# Build TanStack Start for a Node.js runtime
# ==========================================
FROM node:22-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

# IMPORTANT:
# Lovable defaults Nitro to Cloudflare.
# For our Docker container we need a Node server build.
ENV NITRO_PRESET=node_server

RUN npm run build

RUN npm prune --production


# ==========================================
# STAGE 2: RUNNER
# Only contain what we need in production
# ==========================================
FROM node:22-alpine AS runner

WORKDIR /app

ENV NODE_ENV=production
ENV HOST=0.0.0.0
ENV PORT=8080

COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/.output ./.output

USER node

EXPOSE 8080

CMD ["node", ".output/server/index.mjs"]
```
