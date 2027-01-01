#!/usr/bin/pwsh
param(
  [Parameter(Mandatory = $true)]
  [string]$Message
)
Set-Location /srv/www/
Write-Progress -Activity "処理中" -Status "0 / 7" -PercentComplete 0
sudo git add -A
Write-Progress -Activity "処理中" -Status "1 / 7" -PercentComplete 10
sudo git commit -am "$Message"
Write-Progress -Activity "処理中" -Status "2 / 7" -PercentComplete 20
sudo git push
Write-Progress -Activity "処理中" -Status "3 / 7" -PercentComplete 35
Set-Location /srv/www/git/html/MiikunWorld95.git/
sudo git update-server-info
Write-Progress -Activity "処理中" -Status "4 / 7" -PercentComplete 50
Set-Location /srv/www/
sudo git push github
Write-Progress -Activity "処理中" -Status "5 / 7" -PercentComplete 65
sudo git push gitlab
Write-Progress -Activity "処理中" -Status "6 / 7" -PercentComplete 85
sudo git push launchpad
Write-Progress -Activity "処理中" -Status "7 / 7" -PercentComplete 100
Write-Progress -Activity "処理中" -Complete
