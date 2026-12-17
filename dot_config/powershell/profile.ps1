Invoke-Expression (&starship init powershell)

Remove-Item Alias:ls -Force -ErrorAction SilentlyContinue
function ls { eza --icons --group-directories-first @args }

Set-Alias nv nvim -Force
Set-Alias lgt lazygit
