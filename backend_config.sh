# Variables
RG_NAME="CuongDV47-Intern-Devops"
LOCATION="southeastasia"
STORAGE_ACCOUNT_NAME="tfstatedinhvietcuong"
CONTAINER_NAME="tfstate"


az storage account create \
  -n $STORAGE_ACCOUNT_NAME \
  -g $RG_NAME \
  -l $LOCATION \
  --sku Standard_LRS

az storage container create \
  --name $CONTAINER_NAME \
  --account-name $STORAGE_ACCOUNT_NAME

az storage account keys list \
  -g $RG_NAME \
  -n $STORAGE_ACCOUNT_NAME \
  --query '[0].value' -o tsv