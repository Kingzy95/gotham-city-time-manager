#!/bin/bash

kubectl apply -f frontend.deployment.yaml
kubectl apply -f frontend.service.yaml
kubectl apply -f ingress.yaml
kubectl apply -f api.service.yaml
kubectl apply -f api.deployment.yaml

echo "Déploiement terminé."
