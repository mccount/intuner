function Get-JabraInstalledVersion {
    $installLocation = "C:\Program Files (x86)\Jabra\Direct6\jabra-direct.exe"
    $installedVersion = $null
    if (Test-Path -Path $installLocation) {
        $installedVersion = (Get-Item $installLocation).VersionInfo.Fileversion -as [version]
    }
    return $installedVersion
}