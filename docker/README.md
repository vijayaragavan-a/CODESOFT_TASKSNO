# DevOps Launchpad

## CodSoft DevOps Internship - Task 1

A simple Node.js web application containerized using Docker.

## Technologies Used
- Node.js
- Express.js
- Docker
- Docker Hub

## Features
- Web application using Express.js
- Dockerized application
- Container execution
- Browser accessibility through port 3000

## Run Locally

Install dependencies:

npm install

Start application:

node server.js

## Run Using Docker

Build image:

docker build -t devops-launchpad:v1 .

Run container:

docker run -d -p 3000:3000 --name devops-launchpad-container devops-launchpad:v1

Open browser:

http://localhost:3000

## Docker Hub

https://hub.docker.com/r/vijaymoses/devops-launchpad

## Internship

CodSoft DevOps Internship - Task 1