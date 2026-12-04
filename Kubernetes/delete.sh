#!/bin/bash

kubectl delete frontend.deployment.yaml
kubectl delete frontend.service.yaml
kubectl delete ingress.yaml
kubectl delete api.service.yaml
kubectl delete api.deployment.yaml
# Ajoutez d'autres fichiers YAML si nécessaire