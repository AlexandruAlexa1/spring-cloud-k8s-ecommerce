#!/bin/bash
set -euo pipefail

PROFILE="spring-cloud-demo"
NAMESPACE="spring-cloud"

echo "🚀 Starting Minikube with profile '${PROFILE}'..."
if minikube status -p "${PROFILE}" &>/dev/null; then
  echo "⚠️ Minikube profile '${PROFILE}' already exists, attempting to start..."
fi
minikube start --cpus=4 --memory=6000 --driver=docker -p "${PROFILE}"

echo "⚙️ Enabling Ingress addon (optional)..."
if ! minikube addons enable ingress -p "${PROFILE}"; then
  echo "⚠️ Failed to enable ingress addon. You can enable it manually later."
fi

echo "🔧 Setting current kubectl context namespace to '${NAMESPACE}'..."
kubectl config set-context --current --namespace="${NAMESPACE}"

echo "✅ Minikube started with profile '${PROFILE}' and namespace set to '${NAMESPACE}'."
