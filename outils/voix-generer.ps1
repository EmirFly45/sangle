# Regénère les fichiers voice/*.mp3 après une modification des consignes dans index.html.
# Prérequis : Windows (voix « Microsoft Julie »), Node.js et ffmpeg.
# Usage (depuis le dossier du projet) :  powershell -File outils\voix-generer.ps1
$ErrorActionPreference = 'Stop'
$tmp = Join-Path $env:TEMP 'sangle-voix'; New-Item -ItemType Directory -Force $tmp | Out-Null
node outils\voix-phrases.js index.html "$tmp\phrases.json"
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$null = [Windows.Media.SpeechSynthesis.SpeechSynthesizer, Windows.Media.SpeechSynthesis, ContentType = WindowsRuntime]
$null = [Windows.Storage.Streams.DataReader, Windows.Storage.Streams, ContentType = WindowsRuntime]
$asTask = ([System.WindowsRuntimeSystemExtensions].GetMethods() | ? { $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' })[0]
function Await($op, [type]$t) { $task = $asTask.MakeGenericMethod($t).Invoke($null, @($op)); $task.Wait() | Out-Null; $task.Result }
$s = New-Object Windows.Media.SpeechSynthesis.SpeechSynthesizer
$s.Voice = ([Windows.Media.SpeechSynthesis.SpeechSynthesizer]::AllVoices | ? { $_.DisplayName -eq 'Microsoft Julie' })
$s.Options.SpeakingRate = 0.95
$list = Get-Content -Raw -Encoding UTF8 "$tmp\phrases.json" | ConvertFrom-Json
New-Item -ItemType Directory -Force voice | Out-Null
Remove-Item voice\*.mp3 -ErrorAction SilentlyContinue
foreach ($p in $list) {
  $st = Await ($s.SynthesizeTextToStreamAsync($p.t)) ([Windows.Media.SpeechSynthesis.SpeechSynthesisStream])
  $r = New-Object Windows.Storage.Streams.DataReader($st.GetInputStreamAt(0))
  $n = [uint32]$st.Size; Await ($r.LoadAsync($n)) ([uint32]) | Out-Null
  $b = New-Object byte[] $n; $r.ReadBytes($b); [IO.File]::WriteAllBytes("$tmp\$($p.h).wav", $b)
  ffmpeg -loglevel error -y -i "$tmp\$($p.h).wav" -af "silenceremove=start_periods=1:start_threshold=-50dB,areverse,silenceremove=start_periods=1:start_threshold=-50dB,areverse,loudnorm=I=-16:TP=-1.5:LRA=11" -ac 1 -ar 22050 -b:a 40k "voice\$($p.h).mp3"
}
$list | % { $_.h } | ConvertTo-Json -Compress | Set-Content -Encoding ascii voice\list.json
"$($list.Count) phrases enregistrées. Pensez à changer le numéro CACHE dans sw.js."
