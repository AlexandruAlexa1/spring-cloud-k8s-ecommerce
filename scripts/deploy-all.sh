#!/bin/bash

# Set the Kubernetes namespace where all services will be deployed
NAMESPACE="spring-cloud"

echo "🚀 Deploying all services to namespace '$NAMESPACE'..."

# List of all services to deploy using Helm
services=(
  "mysql"
  "product-service"
  "order-service"
  "notification-service"
  "gateway-server"
  "rabbitmq"
  "redis"
  "zipkin"
  "prometheus"
  "grafana"
)

# Loop through each service and deploy it using Helm
for service in "${services[@]}"
do
  echo "Deploying $service..."
  # Upgrade or install the Helm chart for the service in the specified namespace
  helm upgrade --install "$service" ../k8s-charts/"$service" --namespace "$NAMESPACE" --create-namespace
  # Check if the previous command failed
  if [ $? -ne 0 ]; then
    echo "❌ Failed to deploy $service"
    exit 1
  fi
done

echo "✅" "All services deployed successfully in namespace '$NAMESPACE'."