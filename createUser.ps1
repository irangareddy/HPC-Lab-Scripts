param(
    [string]$username,
    [string]$password,
    [int]$expirationDays = 10
)

import-module microsoft.powershell.localaccounts -UseWindowsPowerShell

# Validate parameters
if (-not $username -or -not $password) {
    Write-Host "Please provide a username and password."
    exit
}

# Create a secure password object
$securePassword = ConvertTo-SecureString -String $password -AsPlainText -Force

# Create the local user account
New-LocalUser -Name $username -Password $securePassword -Description "Temporary user account" -AccountNeverExpires:$false -PasswordNeverExpires:$true

# Calculate expiration date
$expirationDate = (Get-Date).AddDays($expirationDays)

# Set the expiration date for the user account
Set-LocalUser -Name $username -AccountExpires $expirationDate

Add-LocalGroupMember -Group "Users" -Member $username
Add-LocalGroupMember -Group "docker-users" -Member $username

# Adding docker images file in the user's folder
$sourceFile = "C:\DockerImages"
$userFolderPath = "C:\Users\$username"

# Simulating the login for user folder creation
Start-Process "cmd.exe" "/c" -Credential (New-Object System.Management.Automation.PSCredential($username, $securePassword)) -WorkingDirectory "C:\"

# Copy file to the User's directory
Start-Sleep -Seconds 10
Copy-Item -Path $sourceFile -Destination $userFolderPath -recurse -force
