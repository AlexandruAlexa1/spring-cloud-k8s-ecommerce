#!/bin/bash

NAMESPACE="spring-cloud"

echo "🧹 Deleting all Helm releases in namespace '$NAMESPACE'..."

# List all releases in the namespace and delete them
releases=$(helm list -n $NAMESPACE -q)

if [ -z "$releases" ]; then
  echo "No Helm releases found in namespace '$NAMESPACE'."
else
  for release in $releases; do
    echo "Deleting release: $release"
    helm uninstall $release -n $NAMESPACE
  done
fi

# Optionally delete the namespace itself (uncomment if needed)
# echo "Deleting namespace '$NAMESPACE'..."
# kubectl delete namespace $NAMESPACE

echo "✅ All releases deleted."
