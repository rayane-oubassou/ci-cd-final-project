#!/bin/bash
# Install the Tekton tasks, PVC and pipeline, then start a pipeline run.
set -e
NS=$(oc project -q)
kubectl apply -f .tekton/tasks.yml
kubectl apply -f .tekton/flake8.yml
kubectl apply -f .tekton/pvc.yml
kubectl apply -f .tekton/pipeline.yml
tkn pipeline start ci-cd-pipeline \
  -p repo-url="https://github.com/rayane-oubassou/ci-cd-final-project.git" \
  -p branch=main \
  -p app-name=cicd-app \
  -p build-image="image-registry.openshift-image-registry.svc:5000/${NS}/cicd-app:latest" \
  -w name=output,claimName=oc-lab-pvc \
  --showlog
