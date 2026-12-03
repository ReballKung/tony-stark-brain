# [เรียนรู้] อ่านออกเสียงข้อความที่ AI เขียน ด้วยเสียงไทยของ Windows (Microsoft Pattara) — พูดตรงตามข้อความทุกคำ
# ใช้: powershell -ExecutionPolicy Bypass -File _skills/read-aloud/speak.ps1 [-File <ไฟล์ข้อความ>] [-Stop]
#   ค่าเริ่มต้น -File = growth/university/.speak.txt · -Stop = หยุดเสียงที่กำลังพูด
# [ระวัง] ต้องรันด้วย Windows PowerShell 5.1 (powershell.exe) เพราะใช้ WinRT · pwsh 7 ใช้ไม่ได้
# ไม่แตะไฟล์อื่นใน vault นอกจากอ่านไฟล์ข้อความ · ไฟล์เสียงชั่วคราวอยู่ใน %TEMP%
param([string]$File, [switch]$Stop, [switch]$Play)

$vault = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
if (-not $File) { $File = Join-Path $vault 'growth\university\.speak.txt' }
$pidFile = Join-Path $env:TEMP 'second-brain-speak.pid'

# หยุดเสียงเดิมก่อนเสมอ (ข้อความใหม่มาแทนที่ ไม่พูดซ้อนกัน)
if (Test-Path $pidFile) {
  $old = Get-Content $pidFile -ErrorAction SilentlyContinue
  if ($old) { Stop-Process -Id $old -Force -ErrorAction SilentlyContinue }
  Remove-Item $pidFile -ErrorAction SilentlyContinue
}
if ($Stop) { 'หยุดเสียงแล้ว'; exit 0 }

if (-not $Play) {
  # [เรียนรู้] รันตัวเองเป็น process แยกแบบซ่อนหน้าต่าง AI จะได้ไม่ต้องรอจนพูดจบ
  if (-not (Test-Path $File)) { Write-Error "ไม่พบไฟล์ข้อความ: $File"; exit 1 }
  $p = Start-Process powershell.exe -WindowStyle Hidden -PassThru -ArgumentList @(
    '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`"", '-File', "`"$File`"", '-Play')
  $p.Id | Set-Content $pidFile
  'กำลังอ่านออกเสียง (พิมพ์ -Stop เพื่อหยุด)'
  exit 0
}

# ---------- ส่วนพูดจริง (-Play) ----------
$text = Get-Content $File -Raw -Encoding UTF8
# [เรียนรู้] ล้าง markdown ให้ฟังรู้เรื่อง: โค้ดยาวไม่อ่าน, ตัดสัญลักษณ์, แถบ progress, emoji
$text = [regex]::Replace($text, '(?s)```.*?```', ' (มีโค้ดบนจอ) ')
$text = [regex]::Replace($text, '\[\[([^\]|]+\|)?([^\]]+)\]\]', '$2')
$text = [regex]::Replace($text, '\[([^\]]+)\]\([^)]+\)', '$1')
$text = [regex]::Replace($text, '\[[█░▓▒ ]+\]', '')
$text = [regex]::Replace($text, '[\uD800-\uDFFF]|[☀-➿️]', '')
$text = [regex]::Replace($text, '[`*_#>|~]|^\s*-{3,}\s*$', ' ', 'Multiline')
$text = [regex]::Replace($text, '[ \t]+', ' ')
if (-not $text.Trim()) { exit 0 }

$null = [Windows.Media.SpeechSynthesis.SpeechSynthesizer, Windows.Media.SpeechSynthesis, ContentType = WindowsRuntime]
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$asTask = [System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
  $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' } | Select-Object -First 1
$synth = New-Object Windows.Media.SpeechSynthesis.SpeechSynthesizer
$th = [Windows.Media.SpeechSynthesis.SpeechSynthesizer]::AllVoices | Where-Object { $_.Language -eq 'th-TH' } | Select-Object -First 1
if ($th) { $synth.Voice = $th }  # ไม่มีเสียงไทย = ใช้เสียงเริ่มต้น (ติดตั้งเพิ่ม: Settings → Time & language → Speech → Add voices → ไทย)
$task = $asTask.MakeGenericMethod([Windows.Media.SpeechSynthesis.SpeechSynthesisStream]).Invoke($null, @($synth.SynthesizeTextToStreamAsync($text)))
$task.Wait()
$wav = Join-Path $env:TEMP 'second-brain-speak.wav'
$in = [System.IO.WindowsRuntimeStreamExtensions]::AsStreamForRead($task.Result)
$out = [System.IO.File]::Create($wav); $in.CopyTo($out); $out.Close(); $in.Close()
(New-Object System.Media.SoundPlayer $wav).PlaySync()
Remove-Item $pidFile -ErrorAction SilentlyContinue
