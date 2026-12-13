param([string]$Env = "prod")
terraform plan -var-file="environments/$Env/terraform.tfvars" -detailed-exitcode
if ($LASTEXITCODE -eq 2) { Write-Warning "Infrastructure drift detected in $Env!" }
