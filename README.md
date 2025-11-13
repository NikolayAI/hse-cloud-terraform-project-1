### 1. **Set YC variables:**
```bash
    export YC_TOKEN=$(yc iam create-token)
    export YC_CLOUD_ID=$(yc config get cloud-id)
    export YC_FOLDER_ID=$(yc config get folder-id)
```

### 2. **Init:**
```bash
    terraform init
```

### 3. **Plan:**
```bash
    terraform plan -var="yc_folder_id=YOUR_FOLDER_ID" -var-file="environments/YOUR_ENV.tfvars"
````
### 4. **Apply:**

```bash
    terraform apply -var="yc_folder_id=YOUR_FOLDER_ID" -var-file="environments/YOUR_ENV.tfvars"
```

**or:**
```bash
    export TF_VAR_yc_folder_id="YOUR_FOLDER_ID"
    terraform apply -var-file="environments/YOUR_ENV.tfvars"
```
