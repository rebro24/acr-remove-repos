#!/bin/bash  

# Prompt for ACR name and prefix  
read -p "Enter the Azure Container Registry name: " ACR_NAME  
read -p "Enter the prefix for the repository names you want to delete: " PREFIX  

# Get a list of repositories  
repositories=$(az acr repository list --name "$ACR_NAME" --output tsv)  

# Array to hold matching repositories  
matching_repos=()  

# Loop through repositories and find those that match the prefix  
for repo in $repositories; do  
    if [[ $repo == $PREFIX* ]]; then  
        matching_repos+=("$repo")  
        echo "Found matching repository: $repo"  
    fi  
done  

# Quit if no repos match the Prefix 
if [ ${#matching_repos[@]} -eq 0 ]; then  
    echo "No repositories matching the prefix '$PREFIX' found in ACR '$ACR_NAME'."  
    exit 0  
fi  

# Print matching repos  
echo "The following repositories matching the prefix '$PREFIX' will be deleted:"  
for repo in "${matching_repos[@]}"; do  
    echo "- $repo"  
done  

# Confirm deletion
read -p "Do you want to proceed with the deletion? (Y/N): " confirmation  

if [[ $confirmation =~ ^[Yy]$ ]]; then  
    # Loop through matching repos and delete them  
    for repo in "${matching_repos[@]}"; do  
        echo "Deleting repository: $repo"  
        az acr repository delete --name "$ACR_NAME" --repository "$repo" --yes  
    done  
    echo "Deletion of matching repositories completed."  
else  
    echo "Deletion cancelled."  
fi
