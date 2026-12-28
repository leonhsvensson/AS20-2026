# TEST AV ANTIVIRUS

## Översikt
Det här är en liten testmiljö för att kontrollera att antivirus/EDR på **Windows** reagerar som väntat. Den använder EICAR-teststrängen (en ofarlig, standardiserad testsignatur som AV-produkter känner igen som “virus” för test).

Projektet innehåller två skript:

- `av-test.py` (Python): skapar en EICAR-testfil och kollar om den blir kvar.
- `get-telemetry.ps1` (PowerShell): hämtar relevanta Windows Defender-händelser från loggen.

## Så kör du
1. Kör testet i projektmappen (PowerShell eller CMD):
   ```powershell
   python av-test.py
   ```
   Alternativ: `py av-test.py`

2. Visa Defender-händelser:
   ```powershell
   .\get-telemetry.ps1
   ```
   Om skriptkörning blockeras i sessionen:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\get-telemetry.ps1
   ```

## Vad som loggas
Skriptet `get-telemetry.ps1` visar de senaste händelserna med ID **1116** (hot identifierat) och **1117** (åtgärd vidtagen) från Windows Defender. I händelserna framgår bland annat:
- **Hotnamn** (t.ex. `Virus:DOS/EICAR_Test_File`)
- **Åtgärd** som loggades (t.ex. karantän eller borttagning av filen)

**Obs:** Kör på Windows. Antivirus kan ta bort eller quarantänsätta `AV-TEST-NOT-DANGEROUS.txt` direkt, vilket är förväntat.

![Skärmdump](dump.png)
