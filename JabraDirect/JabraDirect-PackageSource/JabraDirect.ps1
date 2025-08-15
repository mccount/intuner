. .\Get-JabraLatestVersion.ps1
. .\Get-JabraInstalledVersion.ps1

$error_status = 0

# Check for MDM folder
if (!(Test-Path -Path "C:\MDM")){
    New-Item -Path "C:\" -Name "MDM" -ItemType "Directory"
}

# Check for Jabra folder
if (!(Test-Path -Path "C:\MDM\Jabra")){
    New-Item -Path "C:\MDM" -Name "Jabra" -ItemType "Directory"
}

Start-Transcript -Path "C:\MDM\Jabra\install.log" -Append
$jabradirectInstallerPath = "C:\MDM\Jabra\JabraDirectSetup.exe"
Invoke-WebRequest -Uri "https://jabraxpressonlineprdstor.blob.core.windows.net/jdo/JabraDirectSetup.exe" -OutFile $jabradirectInstallerPath
$latestVersion = Get-JabraLatestVersion
Write-Host "Starting installation of Jabra Direct $latestVersion"
$comm = "/c $jabradirectInstallerPath /install /passive /norestart"
Write-Host "Installationcommand: $comm"
Start-Process -Wait cmd.exe -ArgumentList $comm -NoNewWindow
$installedVersion = Get-JabraInstalledVersion
if ($installedVersion -eq $null) {
    Write-Host "Installation seems failed -> erroring out"
    $error_status = 1
}
if ($installedVersion -lt $latestVersion) {
    Write-Host "Update does not seem to be finished, version is still $installedVersion instead of $latestVersion"
    $error_status = 1
}
if ($installedVersion -eq $latestVersion) {
    Write-Host "Installation looks good, found installed version $installedVersion -> successing out"
    Write-Host "Removing file $jabradirectInstallerPath"
    Remove-Item $jabradirectInstallerPath
}
Stop-Transcript
exit $error_status