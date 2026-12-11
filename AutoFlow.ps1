param([int]$Start = 1)

Add-Type -AssemblyName System.Windows.Forms

# ===== PENGATURAN =====
$delay = 5               # Jeda antar prompt (detik)
# ======================

$file = Join-Path $PSScriptRoot "Prompt.txt"
$lines = Get-Content $file -Encoding UTF8 | Where-Object { $_.Trim() -ne "" }

Write-Host "Total $($lines.Count) prompt. Mulai dari nomor $Start."
Write-Host "Klik kotak prompt di Flow sekarang!"
for ($s = 5; $s -gt 0; $s--) { Write-Host "Mulai dalam $s..."; Start-Sleep 1 }

for ($i = $Start - 1; $i -lt $lines.Count; $i++) {
    $p = $lines[$i].Trim()    # satu baris penuh, tidak ada bagian yang dibuang
    [System.Windows.Forms.Clipboard]::SetText($p)
    Start-Sleep -Milliseconds 300
    [System.Windows.Forms.SendKeys]::SendWait("^a")
    [System.Windows.Forms.SendKeys]::SendWait("^v")
    Start-Sleep -Milliseconds 500
    [System.Windows.Forms.SendKeys]::SendWait("{ENTER}")
    Write-Host "Terkirim $($i + 1) dari $($lines.Count)"
    Start-Sleep -Seconds $delay
}
Write-Host "Selesai."