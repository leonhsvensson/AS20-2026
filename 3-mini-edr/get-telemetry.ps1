#Gets the 4 latests events from the windows defender log.
$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Windows Defender/Operational'
    ID = 1116, 1117
} -MaxEvents 4 -ErrorAction SilentlyContinue

Write-Host "=== Windows Defender Telemetri (Event ID 1116 & 1117) ===" -ForegroundColor Cyan

if ($events) {
$events | Format-List TimeCreated, Id, Message
    } else {
    Write-Host "No events found. Run 'python av-test.py' first!" -ForegroundColor Red
} 