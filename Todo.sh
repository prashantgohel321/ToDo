#!/bin/bash

<< task
Deploy a todo app
and handle the code for errors
task

# step1: Cloning code
cloning() {
  echo "Cloning or moving to the project directory"
  if [ -d "ToDo" ]; then
    echo "The code directory already exists, moving into it."
    cd ToDo || exit 1
  else
    git clone https://github.com/khushiNgm/ToDo.git || { echo "Git clone failed"; exit 1; }
    echo "Cloning successfully :)"
    cd ToDo || exit 1
  fi
}

# step2: Install requirements
Install_Requirements() {
  echo "Installing dependencies: Docker and Nginx"
  sudo apt-get update
  # removed docker-compose since it s not used in this project
  sudo apt-get install docker.io nginx -y || { echo "Failed to install dependencies"; exit 1; }
  echo "Successfully installed dependencies :)"
}

# step3: Required restart and permissions
Required_restart() {
  echo "Setting up permissions and restarting services"
  # addd current user to docker group if not already there
  sudo usermod -aG docker $USER || { echo "Failed to add user to docker group"; exit 1; }
  # Stop Apache if running to free port 80
  if sudo systemctl is-active --quiet apache2; then
    echo "Stopping Apache to free port 80..."
    sudo systemctl stop apache2
    sudo systemctl disable apache2
  fi

  sudo systemctl enable docker
  sudo systemctl enable nginx
  sudo systemctl restart docker nginx || { echo "Failed to restart services"; exit 1; }

  echo "Successfully restarted services :)"
  echo "Applying new Docker permissions immediately with 'newgrp docker'."
  # apply new docker group membership without requiring logout
  newgrp docker # only affects the current shell if executed directly, but is a good practice note
}

# step4: deploying code
Deploy() {
  echo "Deploying the code"

  if [ ! -f Dockerfile ]; then
    echo "Dockerfile not found in $(pwd)"
    exit 1
  fi

  # running docker commands without sudo after newgrp
  docker build -t todo-app . || { echo "Docker build failed"; exit 1; }
  docker run -d -p 8080:80 todo-app:latest || { echo "Docker run failed"; exit 1; }

  echo "Deployment successful :)"
}

echo "******** Start deploying the code ***********"

# execute steps
# main logic is simplified since cloning() handles the initial cd
cloning || { echo "Cloning failed"; exit 1; }

Install_Requirements || { echo "******* Installing error ******"; exit 1; }

Required_restart || { echo "****** FAILED TO RESTART *******"; exit 1; }

Deploy || { echo "******** Sorry deployment failed ********"; exit 1; }