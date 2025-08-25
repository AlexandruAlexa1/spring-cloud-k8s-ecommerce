#!/bin/bash
NAMESPACE="spring-cloud"
PIDS=()

cleanup() {
    echo "Stopping all port-forward processes..."
    for pid in "${PIDS[@]}"; do
        kill $pid 2>/dev/null
    done
    exit 0
}

trap cleanup SIGINT

echo "Forwarding gateway-server on port 8080..."
kubectl port-forward svc/gateway-server 8080:8080 -n $NAMESPACE &
PIDS+=($!)

echo "Forwarding product-service on port 8081..."
kubectl port-forward svc/product-service 8081:8081 -n $NAMESPACE &
PIDS+=($!)

echo "Forwarding order-service on port 8082..."
kubectl port-forward svc/order-service 8082:8082 -n $NAMESPACE &
PIDS+=($!)

echo "Forwarding notification-service on port 8083..."
kubectl port-forward svc/notification-service 8083:8083 -n $NAMESPACE &
PIDS+=($!)

echo "Forwarding rabbitmq on port 15672..."
kubectl port-forward svc/rabbitmq 15672:15672 -n $NAMESPACE &
PIDS+=($!)

echo "Forwarding zipkin on port 9411..."
kubectl port-forward svc/zipkin 9411:9411 -n $NAMESPACE &
PIDS+=($!)

echo "Forwarding prometheus on port 9090..."
kubectl port-forward svc/prometheus 9090:9090 -n $NAMESPACE &
PIDS+=($!)

echo "Forwarding grafana on port 3000..."
kubectl port-forward svc/grafana 3000:3000 -n $NAMESPACE &
PIDS+=($!)

echo "All port-forwards running. Press CTRL+C to stop."
wait
