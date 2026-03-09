#!/bin/bash

# ==============================
# CONFIGURATION
# ==============================

REPO_URL="https://github.com/charanaryan/Weather-App.git"
PROJECT_DIR="Weather-App"
APP_NAME="weather-app"
CONTAINER_NAME="weather-container"
PORT="8000"

# ==============================
# FUNCTION: ERROR HANDLER
# ==============================

handle_error() {
    echo "ERROR: $1"
    exit 1
}

echo "Starting automated deployment..."

# ==============================
# STEP 1 — CHECK DOCKER
# ==============================

if ! command -v docker &> /dev/null
then
    handle_error "Docker is not installed. Please install Docker first."
fi

echo "Docker is installed"

# ==============================
# STEP 2 — CHECK DOCKER SERVICE
# ==============================

if ! systemctl is-active --quiet docker
then
    echo "Docker service not running. Starting Docker..."
    sudo systemctl start docker || handle_error "Failed to start Docker"
fi

echo "Docker service is running"

# ==============================
# STEP 3 — CLONE OR UPDATE REPO
# ==============================

if [ -d "$PROJECT_DIR" ]; then
    echo "Project already exists. Pulling latest code..."
    cd $PROJECT_DIR || handle_error "Cannot enter project directory"
    
    git pull || handle_error "Git pull failed"
else
    echo "Cloning repository..."
    
    git clone $REPO_URL || handle_error "Git clone failed"
    
    cd $PROJECT_DIR || handle_error "Cannot enter project directory"
fi

# ==============================
# STEP 4 — BUILD DOCKER IMAGE
# ==============================

echo "Building Docker image..."

docker build -t $APP_NAME . || handle_error "Docker build failed"

echo "Docker image built successfully"

# ==============================
# STEP 5 — CHECK IF CONTAINER EXISTS
# ==============================

if docker ps -a --format '{{.Names}}' | grep -Eq "^${CONTAINER_NAME}\$"; then
    
    echo "Container already exists"

    if docker ps --format '{{.Names}}' | grep -Eq "^${CONTAINER_NAME}\$"; then
        echo "Stopping running container..."
        docker stop $CONTAINER_NAME || handle_error "Failed to stop container"
    fi

    echo "Removing old container..."
    docker rm $CONTAINER_NAME || handle_error "Failed to remove container"

fi

# ==============================
# STEP 6 — RUN NEW CONTAINER
# ==============================

echo "Starting new container..."

docker run -d -p $PORT:$PORT --name $CONTAINER_NAME $APP_NAME \
|| handle_error "Failed to start container"

echo "Container started successfully"

# ==============================
# STEP 7 — VERIFY DEPLOYMENT
# ==============================

sleep 3

if docker ps --format '{{.Names}}' | grep -Eq "^${CONTAINER_NAME}\$"; then
    echo "Deployment successful"
    echo "Application running at:"
    echo "http://$(curl -s ifconfig.me):$PORT"
else
    handle_error "Container failed to start"
fi

echo "Deployment completed successfully"
