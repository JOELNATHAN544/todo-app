# Database Setup Guide

This guide will help you set up the PostgreSQL database for the Todo application using Docker.

## Prerequisites

- Java JDK 17 or higher
- Maven
- Multipass with k3s instance (Docker installed in the instance)

## Quick Setup

### 1. Set up PostgreSQL with Docker
```bash
# Run the setup script
./setup-postgres.sh
```

This script will:
- Copy the Dockerfile to your k3s instance
- Build the PostgreSQL Docker image
- Run the PostgreSQL container

### 2. Run the Application
```bash
cd todo-backend
mvn spring-boot:run -Dspring.profiles.active=prod
```

## Managing the PostgreSQL Container

Use the management script to control the PostgreSQL container:

```bash
# Check container status
./manage-postgres.sh status

# Start the container
./manage-postgres.sh start

# Stop the container
./manage-postgres.sh stop

# View container logs
./manage-postgres.sh logs

# Restart the container
./manage-postgres.sh restart

# Remove the container
./manage-postgres.sh remove
```

## Environment Variables

The application uses the following environment variables (defined in `todo-backend/env.properties`):

```properties
# Database Configuration
DB_HOST=localhost
DB_PORT=5432
DB_NAME=todo_db
DB_USERNAME=todo_user
DB_PASSWORD=todo_password

# Application Configuration
SERVER_PORT=8081
SPRING_PROFILES_ACTIVE=prod

# Logging
LOGGING_LEVEL=INFO
```

## Profiles

The application supports different profiles:

- **dev**: Uses H2 in-memory database (default)
- **prod**: Uses PostgreSQL database

To run with a specific profile:
```bash
mvn spring-boot:run -Dspring.profiles.active=prod
```

## Database Schema

The application will automatically create the following tables:
- `users`: User accounts
- `todos`: Todo items

## Troubleshooting

### Container Issues
1. Check if the container is running: `./manage-postgres.sh status`
2. View container logs: `./manage-postgres.sh logs`
3. Restart the container: `./manage-postgres.sh restart`

### Connection Issues
1. Ensure the PostgreSQL container is running
2. Check if the port 5432 is accessible
3. Verify the connection details in `application-prod.properties`

### Permission Issues
1. Make sure Docker is running in the k3s instance
2. Check if the ubuntu user has Docker permissions

## Development vs Production

- **Development**: Use `dev` profile with H2 database (no setup required)
- **Production**: Use `prod` profile with PostgreSQL database

## Useful Commands

```bash
# Set up PostgreSQL
./setup-postgres.sh

# Check container status
./manage-postgres.sh status

# View logs
./manage-postgres.sh logs

# Stop and remove container
./manage-postgres.sh remove

# Run application
cd todo-backend && mvn spring-boot:run -Dspring.profiles.active=prod
```

## Manual Setup (Alternative)

If you prefer to set up PostgreSQL manually:

### 1. SSH into the k3s instance
```bash
sudo multipass shell k3s
```

### 2. Build and run the container manually
```bash
cd /home/ubuntu
docker build -f Dockerfile.postgres -t todo-postgres .
docker run -d --name todo-postgres -p 5432:5432 todo-postgres
```

### 3. Check if it's running
```bash
docker ps
``` 