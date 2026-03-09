# iam-automation-scripts
# AD to Okta Sync — POC
Step 1: Creating users in Active Directory using PowerShell

## Environment
- Domain: lab.local
- OU: IAM-LAB
- Okta AD Sync: Enabled

## Files
- `Create-IAMLabUsers-CSV.ps1` — PowerShell script to create users
- `users.csv` — CSV template with user details

## How to use
1. Fill in users.csv with user details
2. Run: C:\Create-IAMLabUsers-CSV.ps1
3. Users get created in IAM-LAB OU automatically
4. Okta AD Agent syncs users to Okta

## Author
IAM Admin | lab.local
