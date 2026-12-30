# Sprawdza, czy pakiety winget i adresy z docs/zrodla.md nadal istnieja.
# Narzedzie dla autora zestawu. Instalator go nie uruchamia.
# Niczego nie instaluje i niczego nie zmienia. Uruchomienie:
#   powershell -File narzedzia\sprawdz-zrodla.ps1
# (jesli system blokuje skrypty, uruchom te same polecenia recznie; nie zmieniaj zasad wykonywania skryptow na stale)

$ErrorActionPreference = 'Continue'
$bledy = 0

$pakiety = @(
  'Anthropic.Claude', 'Anthropic.ClaudeCode', 'Bitwarden.Bitwarden', 'Google.GoogleDrive',
  'Obsidian.Obsidian', 'Rclone.Rclone', 'astral-sh.uv', 'Git.Git', 'GitHub.cli',
  'OpenAI.Codex', 'OpenJS.NodeJS.LTS'
)

$adresy = @(
  'https://code.claude.com/docs',
  'https://bitwarden.com',
  'https://vault.bitwarden.eu',
  'https://obsidian.md',
  'https://rclone.org/drive/',
  'https://localvoice.budujemyai.pl',
  'https://github.com/baranowskiconsulting/localvoice_budujemyai',
  'https://docs.astral.sh/uv/',
  'https://handy.computer',
  'https://github.com/cjpais/Handy',
  'https://git-scm.com',
  'https://cli.github.com',
  'https://github.com/openai/codex',
  'https://github.com/openai/codex-plugin-cc',
  'https://nodejs.org',
  'https://docs.grok.com/build/overview',
  'https://x.ai/cli/install.ps1',
  'https://x.ai/cli/install.sh',
  'https://claude.ai/customize/connectors'
)

Write-Host '== Pakiety winget =='
if (Get-Command winget -ErrorAction SilentlyContinue) {
  foreach ($id in $pakiety) {
    $wynik = winget show --id $id -e --source winget 2>$null | Out-String
    $wersja = ([regex]::Match($wynik, '(?m)^(Version|Wersja):\s*(.+)$')).Groups[2].Value.Trim()
    if ($wersja) { Write-Host ("OK    {0,-24} {1}" -f $id, $wersja) }
    else { Write-Host ("BRAK  {0}" -f $id); $bledy++ }
  }
} else {
  Write-Host 'winget nie jest dostepny na tym komputerze - pomijam pakiety.'
}

Write-Host ''
Write-Host '== Adresy =='
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
foreach ($u in $adresy) {
  $kod = 0
  try {
    $r = Invoke-WebRequest -Uri $u -Method Get -UseBasicParsing -TimeoutSec 20 -MaximumRedirection 5 -UserAgent 'Mozilla/5.0 (sprawdz-zrodla)'
    $kod = [int]$r.StatusCode
  } catch {
    if ($_.Exception.Response) { $kod = [int]$_.Exception.Response.StatusCode }
  }
  # 401/403 oznacza, ze strona istnieje, ale wymaga logowania albo blokuje automaty
  if ($kod -ge 200 -and $kod -lt 400) { Write-Host ("OK    {0}  ({1})" -f $u, $kod) }
  elseif ($kod -eq 401 -or $kod -eq 403) { Write-Host ("OK*   {0}  ({1}: istnieje, wymaga logowania lub blokuje automaty)" -f $u, $kod) }
  else { Write-Host ("BLAD  {0}  ({1})" -f $u, $kod); $bledy++ }
}

Write-Host ''
if ($bledy -eq 0) { Write-Host 'Wszystko sie zgadza.' } else { Write-Host ("Do sprawdzenia recznie: {0}" -f $bledy) }
exit $bledy
