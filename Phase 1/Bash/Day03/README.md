# Weather App – Dockerized Automated Deployment

## Overview

This project demonstrates how to deploy a simple Weather Web Application using **Docker containerization and Bash automation**.
The application is containerized using **Docker**, served through **NGINX**, and deployed on a cloud server using **Amazon EC2**.

The deployment process is fully automated through a Bash script that handles repository cloning, image building, container management, and application deployment.

---

# Project Objectives

* Containerize a frontend application using Docker
* Serve the application using Nginx inside a container
* Automate deployment using Bash scripting
* Handle errors and conditions in deployment automation
* Deploy the containerized application on a cloud server

---

# Architecture

```
GitHub Repository
        │
        ▼
   EC2 Instance
        │
        ▼
   Bash Deployment Script
        │
        ▼
    Docker Build
        │
        ▼
 Docker Container (NGINX)
        │
        ▼
  Application running on Port 8000
```

---

# Technologies Used

* HTML / CSS / JavaScript
* Bash Scripting
* Docker
* Nginx
* Git & GitHub
* AWS EC2

---

# Project Structure

```
Weather-App
│
├── index.html
├── style.css
├── script.js
│
├── Dockerfile
│
├── nginx
│   └── default.conf
│
└── deploy.sh
```

---

# Docker Configuration

The application is served using Nginx inside a Docker container.

### Dockerfile

```
FROM nginx:alpine

COPY . /usr/share/nginx/html
COPY nginx/default.conf /etc/nginx/conf.d/default.conf

EXPOSE 8000

CMD ["nginx", "-g", "daemon off;"]
```

---

# Nginx Configuration

The Nginx server is configured to listen on port **8000**.

```
server {
    listen 8000;

    location / {
        root /usr/share/nginx/html;
        index index.html;
    }
}
```

---

# Automated Deployment Script

The `deploy.sh` script automates the entire deployment process.

### Features

* Checks if Docker is installed
* Ensures Docker service is running
* Clones repository if not present
* Pulls latest code if repository already exists
* Builds Docker image
* Stops and removes existing container
* Starts a new container
* Verifies deployment

---

# Deployment Steps

### 1. Clone Repository

```
git clone https://github.com/charanaryan/Weather-App.git
cd Weather-App
```

---

### 2. Make Script Executable

```
chmod +x deploy.sh
```

---

### 3. Run Deployment

```
./deploy.sh
```

---

# Container Execution

The deployment script runs the container using:

```
docker run -d -p 8000:8000 --name weather-container weather-app
```

This maps:

```
Host Port: 8000
Container Port: 8000
```

---

# Access the Application

After deployment, the application can be accessed via:

```
http://<EC2-PUBLIC-IP>:8000
```

Example:

```
http://3.110.87.194:8000
```

---

# Error Handling in Automation

The script handles multiple conditions:

### Repository Handling

* If repository exists → perform `git pull`
* If repository does not exist → perform `git clone`

### Docker Checks

* Stops script if Docker is not installed
* Starts Docker service if it is inactive

### Container Management

* Stops running container if it exists
* Removes old container before starting a new one

### Deployment Verification

* Confirms the container started successfully

---

# Key DevOps Concepts Demonstrated

* Containerization
* Infrastructure automation
* Bash scripting for deployments
* Docker image lifecycle
* Cloud deployment on EC2

---

# Future Improvements

* Implement CI/CD pipeline with GitHub Actions
* Push Docker images to Docker Hub
* Add Nginx reverse proxy with domain name
* Add HTTPS using SSL certificates
* Automate deployment on every GitHub push

---

# Author

Aryan Charan

