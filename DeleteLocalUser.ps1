# Get the current Date
$currentDate = Get-date

# List of all local users
$users = Get-LocalUser

foreach ($user in $users){
        # Get user description and password creation date
        $userDescription = (Get-LocalUser -Name $user.Name).Description
        $creationDate = (Get-LocalUser -Name $user.Name).PasswordLastSet

        # Checking description and account creation days
        if ($userDescription -eq "Temporary user account" -and $creationDate.AddDays(7) -lt $currentDate) {
                Remove-LocalUser -Name $user.Name

                #Delete the user folder from C:\Users directory for cleanup
                $username = $user.Name
                $userFolderPath = "C:\Users\$username"
                # Clean up user files
                Remove-Item -Path $userFolderPath -recurse -force
        }
}
