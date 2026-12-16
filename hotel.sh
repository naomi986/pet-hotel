#!/bin/bash
#Pet_Hotal 
#Lab B. create satff and assign the minimum required permissions
# Resource Group
RG="/subscriptions/a6cd0dbf-844e-45d1-8de6-0f0ac84e6ccb/resourceGroups/rg-floor-naema"

# Fridge container
FRIDGE="$RG/providers/Microsoft.Storage/storageAccounts/storeroomnaema5678/blobServices/default/containers/fridge"

# Give Mona Contributor role
az role assignment create --assignee "mona@naemaacademygmail.onmicrosoft.com" --role "Contributor" --scope "$RG"

# Give Sara Reader role
az role assignment create --assignee "sara@naemaacademygmail.onmicrosoft.com" --role "Reader" --scope "$RG"

# Give Laila Storage Blob Data Contributor role
az role assignment create --assignee "laila@naemaacademygmail.onmicrosoft.com" --role "Storage Blob Data Contributor" --scope "$FRIDGE"

# Create desserts fridge
az storage container create --name desserts --account-name storeroomnaema5678 --auth-mode login

# Give Laila (Pet Sitter) access to desserts
az role assignment create --assignee "laila@naemaacademyymail.onmicrosoft.com" --role "Storage Blob Data Contributor" --scope "/subscriptions/a6cd0dbf-844e-45d1-8de6-0f0ac84e6ccb/resourceGroups/rg-floor-naema/providers/Microsoft.Storage/storageAccounts/storeroomnaema5678/blobServices/default/containers/desserts"
