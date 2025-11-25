# check if docker process is running
$dockerProcess = Get-Process | Where-Object {$_.ProcessName -eq "Docker Desktop" -or $_.ProcessName -eq "DockerDesktop"}

if ($dockerProcess -eq $null){
        # start docker desktop if its not running
Start-Process "C:\Program Files\Docker\Docker\Docker Desktop.exe"
}
