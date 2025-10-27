# 📝 Simple To-Do Application

This is a simple and **To-Do Web App** built using **HTML**, **CSS**, and **JavaScript**.  
It allows users to add, delete, and manage tasks, and can be easily deployed using **Docker** with **Nginx**.

![alt text](demo.gif)

## ⚙️ Requirements

This project requires the following tools:

| Tool | Version (Recommended) | Purpose |
|------|------------------------|----------|
| **Docker** | Latest | To build and run the application inside a container |
| **Nginx (alpine)** | Base Image | Used as a lightweight web server |
| **Modern Browser** | — | To view and use the app |

# Installation 
1. Clone the repository
<pre>git clone https://github.com/khushiNgm/ToDo </pre>

2. Build the app
<pre>docker build todo-app . </pre>

3. Run the code
<pre>docker run -d -p 8080:80 todo-app:latest </pre>

# Nginx
Install Nginx reverse proxy to make this application available
<pre>sudo apt-get update</pre> <pre>sudo apt install nginx</pre>
