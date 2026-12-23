# PowerShell 7 profile, loaded from $PROFILE.CurrentUserAllHosts (see setup.ps1)

$env:EDITOR = 'vim'

# starship defines the prompt, and mise wraps it, so keep this order
if (Get-Command starship -ErrorAction SilentlyContinue) {
  Invoke-Expression (&starship init powershell)
}

if (Get-Command mise -ErrorAction SilentlyContinue) {
  (&mise activate pwsh) | Out-String | Invoke-Expression
}
