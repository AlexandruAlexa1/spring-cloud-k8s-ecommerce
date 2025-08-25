#!/bin/bash

# =========================
# Configuration
# =========================
DOCKER_USER="xalx1"    # your Docker Hub username
VERSION="2.0.1-k8s"    # version/tag of the images
SERVICES=("gateway-server" "order-service" "product-service" "notification-service")

# =========================
# Build & Push
# =========================
# Iterate over each service and build & push the corresponding Docker image
for SERVICE in "${SERVICES[@]}"; do
    IMAGE_NAME="$DOCKER_USER/$SERVICE:$VERSION"

    echo "🚀 Building image for $SERVICE..."
    docker build -t "$IMAGE_NAME" "../$SERVICE"

    # Check if the build was successful
    if [ $? -ne 0 ]; then
        echo "❌ Build failed for $SERVICE. Stopping script."
        exit 1
    fi

    echo "📤 Pushing image $IMAGE_NAME to Docker Hub..."
    docker push "$IMAGE_NAME"

    # Check if the push was successful
    if [ $? -ne 0 ]; then
        echo "❌ Push failed for $SERVICE. Stopping script."
        exit 1
    fi

    echo "✅ $SERVICE successfully published!"
    echo "----------------------------------"
done

echo "🎉 All services have been built and pushed!"
