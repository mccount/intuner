function Get-JabraLatestVersion {
    $randnr = Get-Random -Maximum 10000
    $jsonURL = "https://jabraexpressonlinejdo.jabra.com/jdo/jdo.json?$randnr"
    $data = Invoke-RestMethod -Uri $jsonURL
    $latestVersion = ($data.PSObject.Properties|Where-Object {$_.Name -eq "WindowsVersion"}).Value -as [version]
    return $latestVersion
}