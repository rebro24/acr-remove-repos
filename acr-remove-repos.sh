#!/bin/bash  

# Prompt for ACR name and prefix  
read -p "Enter the Azure Container Registry name: " ACR_NAME  
read -p "Enter the prefix for the repository names you want to delete: " PREFIX  

# Get a list of repositories  
repositories=$(az acr repository list --name "$ACR_NAME" --output tsv)  

if [ $? -ne 0 ]; then  
    printf "Failed to fetch repositories from ACR '%s'. Check ACR name and permissions.\n" "$ACR_NAME"  
    exit 1  
fi  

# Array to hold matching repositories  
matching_repos=()  

# Loop through repositories and find those that match the prefix  
for repo in $repositories; do  
    if [[ $repo == $PREFIX* ]]; then  
        matching_repos+=("$repo")  
        printf "Found matching repository: %s\n" "$repo"  
    fi  
done  

# Check if there are any matching repositories  
if [ ${#matching_repos[@]} -eq 0 ]; then  
    printf "No repositories matching the prefix '%s' found in ACR '%s'.\n" "$PREFIX" "$ACR_NAME"  
    exit 0  
fi  
# Clean the matching_repos array to remove carriage return characters  
for i in "${!matching_repos[@]}"; do  
    # Remove carriage return characters  
    matching_repos[$i]=$(echo "${matching_repos[$i]}" | tr -d '\r')  
done  

# Print matching repositories and ask for confirmation  
printf "The following repositories matching the prefix '%s' will be deleted:\n" "$PREFIX"  
for repo in "${matching_repos[@]}"; do  
    printf " %s\n" "$repo"  
done  

read -p "Do you want to proceed with the deletion? (Y/N): " confirmation  

if [[ $confirmation =~ ^[Yy]$ ]]; then  
    # Loop through matching repositories and delete them  
    for repo in "${matching_repos[@]}"; do  
        printf "Deleting repository: %s\n" "$repo"
# Uncomment below to print the fully formed Delete Command        
        #printf "Command: az acr repository delete --name \"%s\" --repository \"%s\" --yes\n" "$ACR_NAME" "$repo"

# Uncomment below to print values in the array
        #declare -p matching_repos  

        #Delete the repos
        az acr repository delete --name "$ACR_NAME" --repository "$repo" --yes  

        if [ $? -ne 0 ]; then  
            printf "Failed to delete repository: %s. It may not exist.\n" "$repo"  
        else  
            printf "Successfully deleted repository: %s.\n" "$repo"  
        fi  
    done  
    printf "Deletion of matching repositories completed.\n"  
else  
    printf "Deletion cancelled.\n"  
fi