# NextOps Terraform (Dev / QA / Prod)

This package retains the supplied Parent/Child modules, variable names, `for_each` logic and resource definitions. Only environment-specific Azure resource names, matching references, Parent module source paths, and the duplicate database NSG name were adjusted.

## Run from PowerShell

```powershell
cd .\Dev\Parent
terraform init
terraform validate
terraform plan
```

For QA or Prod, use `.\QA\Parent` or `.\Prod\Parent` instead. **Review the plan before apply.** Each Parent directory has its own Terraform working directory/state; configure a separate remote backend per environment before team use.

## Security and deployment notes

- The password in the uploaded code was exposed. It has been replaced by `REPLACE_WITH_UNIQUE_STRONG_PASSWORD` in all three environment tfvars. Rotate the old password and supply different strong passwords securely before deployment. Avoid committing secrets or state files.
- Your original code creates public IPs for frontend, backend and database and NSGs, but does not attach NSGs to NICs. This is unchanged to respect the request. Review access controls before using QA/Prod.
- Names change for resources previously deployed under the old names. Terraform may plan to create replacements; check state and plan carefully.
- The same address ranges are retained in isolated environment VNets, as in the original code.
- Provider configuration is preserved as provided. Ensure Azure authentication/subscription configuration is correct.
