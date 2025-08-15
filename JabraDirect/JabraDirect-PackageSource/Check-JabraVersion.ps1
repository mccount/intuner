function Get-JabraLatestVersion {
    $randnr = Get-Random -Maximum 10000
    $jsonURL = "https://jabraexpressonlinejdo.jabra.com/jdo/jdo.json?$randnr"
    $data = Invoke-RestMethod -Uri $jsonURL
    $latestVersion = ($data.PSObject.Properties|Where-Object {$_.Name -eq "WindowsVersion"}).Value -as [version]
    return $latestVersion
}

function Get-JabraInstalledVersion {
    $installLocation = "C:\Program Files (x86)\Jabra\Direct6\jabra-direct.exe"
    $installedVersion = $null
    if (Test-Path -Path $installLocation) {
        $installedVersion = (Get-Item $installLocation).VersionInfo.Fileversion -as [version]
    }
    return $installedVersion
}

if ((Get-JabraInstalledVersion) -eq $null) {
    #not installed
    Write-Host "Jabra Direct is not installed"
    exit 1
}

if ((Get-JabraInstalledVersion) -lt (Get-JabraLatestVersion)) {
    #update needed
    Write-Host "Jabra Direct needs an update"
    exit 1
}

if ((Get-JabraInstalledVersion) -eq (Get-JabraLatestVersion)) {
    #all good
    Write-Host "Jabra Direct is installed and up to date"
    exit 0
}