#!/bin/bash

# Simple PostgreSQL setup script for Todo App
echo "Setting up PostgreSQL for Todo App..."

# Copy the Dockerfile to the k3s instance
echo "Copying Dockerfile to k3s instance..."
sudo multipass copy-files Dockerfile.postgres k3s:/home/ubuntu/

# Build and run the PostgreSQL container
echo "Building and running PostgreSQL container..."
sudo multipass exec k3s -- sh -c "
cd /home/ubuntu && 
docker build -f Dockerfile.postgres -t todo-postgres . &&
docker run -d --name todo-postgres -p 5432:5432 todo-postgres
"

echo "PostgreSQL setup completed!"
echo "Database: todo_db"
echo "User: todo_user"
echo "Password: todo_password"
echo "Port: 5432"
echo ""
echo "You can now run the application with:"
echo "cd todo-backend && mvn spring-boot:run -Dspring.profiles.active=prod" 