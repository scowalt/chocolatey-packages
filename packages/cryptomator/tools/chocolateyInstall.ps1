$ErrorActionPreference = 'Stop'

$url = 'https://github.com/cryptomator/cryptomator/releases/download/1.20.0/Cryptomator-1.20.0-x64.msi'
$checksum = 'ba16356a130b16308febcb1cc359a9715bd75259dd9d6d1555f30ab1b0c6686b'

$packageArgs = @{
  packageName            = 'cryptomator'
  fileType               = 'msi'
  url64bit               = $url
  checksum64             = $checksum
  checksumType64         = 'sha256'
  silentArgs             = '/qn /norestart DISABLEUPDATECHECK=1'
  validExitCodes         = @(0, 3010, 1641)
  registryUninstallerKey = 'Cryptomator'
}
Install-ChocolateyPackage @packageArgs
