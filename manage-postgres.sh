#!/bin/bash

# PostgreSQL container management script
# Usage: ./manage-postgres.sh [start|stop|status|logs|restart|remove]

ACTION=${1:-status}

case $ACTION in
    "start")
        echo "Starting PostgreSQL container..."
        sudo multipass exec k3s -- docker start todo-postgres
        ;;
    "stop")
        echo "Stopping PostgreSQL container..."
        sudo multipass exec k3s -- docker stop todo-postgres
        ;;
    "status")
        echo "PostgreSQL container status:"
        sudo multipass exec k3s -- docker ps -a --filter name=todo-postgres
        ;;
    "logs")
        echo "PostgreSQL container logs:"
        sudo multipass exec k3s -- docker logs todo-postgres
        ;;
    "restart")
        echo "Restarting PostgreSQL container..."
        sudo multipass exec k3s -- docker restart todo-postgres
        ;;
    "remove")
        echo "Removing PostgreSQL container..."
        sudo multipass exec k3s -- docker stop todo-postgres 2>/dev/null
        sudo multipass exec k3s -- docker rm todo-postgres 2>/dev/null
        ;;
    *)
        echo "Usage: $0 [start|stop|status|logs|restart|remove]"
        echo "  start   - Start the PostgreSQL container"
        echo "  stop    - Stop the PostgreSQL container"
        echo "  status  - Show container status"
        echo "  logs    - Show container logs"
        echo "  restart - Restart the container"
        echo "  remove  - Remove the container"
        ;;
esac 