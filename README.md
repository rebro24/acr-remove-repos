# ACR-Remove-Repos

This is a script to facilitate the removal of repositories in the Azure Container Registry. This should be helpful for customers that use MirrorMgr or some other tool to push Viya images to ACR, but need to remove the existing images prior to pushing newer images.

## Installation

Clone the repository or copy and paste the contents of the script to a machine that has access to your Azure subscription.

This does require Azure CLI to be installed which can be found here: 
```html
https://learn.microsoft.com/en-us/cli/azure/install-azure-cli-linux?view=azure-cli-latest&pivots=apt
```


```bash
# Clone the Repo
git clone https://github.com/rebro24/acr-remove-repos.git 
```

## Usage

```bash
# Authenticate to Azure
az login

# Make Script Executable
sudo chmod +x acr-remove-repos.sh

# Execute Script
./acr-remove-repos.sh

```

You will be prompted to enter in the name of your Azure container registry. Then you will be prompted to enter in a prefix of the image names you want to delete. 

