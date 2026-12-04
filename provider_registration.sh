#!/bin/bash

# ================== CONFIG ==================
# Log in first if not already logged in:  az login

providers=(
  "Microsoft.Insights"
  "Microsoft.AlertsManagement"
  "Microsoft.OperationalInsights"
  "Microsoft.OperationsManagement"
  "Microsoft.Automation"
  "Microsoft.Security"
  "Microsoft.Network"
  "Microsoft.EventGrid"
  "Microsoft.ManagedIdentity"
  "Microsoft.GuestConfiguration"
  "Microsoft.Advisor"
  "Microsoft.PolicyInsights"
  "Microsoft.ContainerInstance"
  "Microsoft.Storage"
  "Microsoft.Compute"
  "Microsoft.ResourceHealth"
  "Microsoft.KeyVault"
  "Microsoft.Sql"
  "Microsoft.Capacity"
  "Microsoft.ManagedServices"
  "Microsoft.Management"
  "Microsoft.SecurityInsights"
  "Microsoft.Blueprint"
  "Microsoft.Cache"
  "Microsoft.RecoveryServices"
)
# ===========================================

echo "Starting resource provider registration across all subscriptions..."

for sub in $(az account list --query "[].id" -o tsv); do
  az account set --subscription "$sub" > /dev/null
  sub_name=$(az account show --query name -o tsv)

  echo "────────────────────────────────────────────"
  echo "Processing subscription: $sub_name ($sub)"
  echo "────────────────────────────────────────────"

  for provider in "${providers[@]}"; do
    state=$(az provider show --namespace "$provider" --query "registrationState" -o tsv 2>/dev/null || echo "NotRegistered")

    if [ "$state" = "Registered" ]; then
      echo "✅ $provider is already registered"
    else
      echo "🔄 Registering $provider ..."
      az provider register --namespace "$provider" > /dev/null
      echo "   → Registration started (async - may take a few minutes)"
    fi
  done
done

echo ""
echo "🎉 All providers have been processed across all subscriptions!"
