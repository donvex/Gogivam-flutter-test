# Docker Deployment Guide

This guide explains how to deploy the Flutter web application using Docker.

## Prerequisites

- Docker installed on your system
- Docker Compose installed (optional, for easier deployment)

## Building and Running with Docker

### Option 1: Using Docker directly

1. Build the Docker image:
   ```bash
   docker build -t gogivan-flutter-app .
   ```

2. Run the container:
   ```bash
   docker run -p 4240:80 --name gogivan-flutter-app gogivan-flutter-app
   ```

3. Access the application at `http://localhost:4240`

### Option 2: Using Docker Compose (Recommended)

1. Build and start the application:
   ```bash
   docker-compose up --build
   ```

2. To run in detached mode (background):
   ```bash
   docker-compose up -d --build
   ```

3. Access the application at `http://localhost:4240`

4. To stop the application:
   ```bash
   docker-compose down
   ```

## Docker Image Details

- **Base Image**: Ubuntu 20.04 for building, nginx:alpine for serving
- **Flutter SDK**: Latest stable version
- **Web Server**: Nginx with optimized configuration for Flutter web apps
- **Port**: 80 (mapped to 4240 on host)

## Production Considerations

- The image is optimized for production with:
  - Gzip compression enabled
  - Proper caching headers for static assets
  - Security headers configured
  - Health checks configured in docker-compose

## Environment Variables

Currently, no environment variables are required. If you need to add configuration:

1. Modify the `docker-compose.yml` file to include environment variables
2. Update your Flutter app to read these variables if needed

## Troubleshooting

- If build fails, ensure you have sufficient disk space and memory
- Check Docker logs: `docker logs gogivan-flutter-app`
- For docker-compose: `docker-compose logs`

## File Structure

- `Dockerfile`: Multi-stage build configuration
- `nginx.conf`: Nginx server configuration optimized for Flutter web
- `docker-compose.yml`: Orchestration for easy deployment
- `.dockerignore`: Excludes unnecessary files from Docker context