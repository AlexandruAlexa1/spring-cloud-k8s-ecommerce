#!/bin/bash

NAMESPACE="spring-cloud"

echo "🔍 Pods status in namespace '$NAMESPACE':"
kubectl get pods -n $NAMESPACE --color=always

# Check if there are pods that are not in Running or Completed state
PROBLEM_PODS=$(kubectl get pods -n $NAMESPACE --no-headers | awk '$3 != "Running" && $3 != "Completed" {print $1 ":" $3}')

if [[ -n "$PROBLEM_PODS" ]]; then
  echo -e "\n⚠️  Warning: Found pods NOT in Running/Completed state:"
  echo "$PROBLEM_PODS"
else
  echo -e "\n✅ All pods are Running or Completed."
fi

echo -e "\n🔌 Services status in namespace '$NAMESPACE':"
kubectl get svc -n $NAMESPACE --color=always

echo -e "\n🌐 Ingress status in namespace '$NAMESPACE':"
kubectl get ingress -n $NAMESPACE --color=always

echo -e "\n📋 Recent events in namespace '$NAMESPACE':"
kubectl get events -n $NAMESPACE --sort-by='.metadata.creationTimestamp' | tail -n 10
