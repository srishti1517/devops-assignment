\# DevOps Assignment Submission



\## Overview



This project provisions complete Azure infrastructure using Terraform and deploys a containerized application to Azure Kubernetes Service (AKS).



Infrastructure includes:



• Azure Resource Group

• Virtual Network and Subnet

• Azure Container Registry (ACR)

• Azure Kubernetes Service (AKS)

• Linux Virtual Machine (Agent VM)



Application deployment includes:



• Docker image build

• Push to Azure Container Registry

• Deployment to AKS

• Exposure using Kubernetes Service



---



\## Tools Used



Terraform

Azure CLI

Docker

Kubernetes (kubectl)

Azure Kubernetes Service



---



\## Infrastructure Provisioning



Initialize Terraform:



terraform init



Plan infrastructure:



terraform plan



Apply infrastructure:



terraform apply



---



\## Connect to VM



az vm list-ip-addresses --output table



ssh azureuser@<VM\_PUBLIC\_IP>



---



\## Build and Push Docker Image



cd app



az acr login --name <ACR\_NAME>



docker build -t <ACR\_NAME>.azurecr.io/nginx:v1 .



docker push <ACR\_NAME>.azurecr.io/nginx:v1



---



\## Deploy Application to AKS



Get AKS credentials:



az aks get-credentials 

--resource-group devops-assignment-rg 

--name devops-assignment-aks



Deploy:



kubectl apply -f deployment.yaml

kubectl apply -f service.yaml



Verify:



kubectl get pods

kubectl get service



---



\## Output



Application is accessible via LoadBalancer external IP.



---



\## Author



Srishti Srivastava



