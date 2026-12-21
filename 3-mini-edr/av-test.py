#!/usr/bin/env python3
import platform
import hashlib
import time 

system = platform.system()
if system == "Windows":
    #Continue with Windows-specific code
    print("Windows detected. Continuing with Windows-specific code")

elif system == "Linux":
    #Continue with Linux-specific code
    print("Linux detected. This script is meant for windows")
    exit()

elif system == "Darwin":
    #Continue with macOS-specific code
    print("macOS detected. This script is meant for windows ")
    exit()

else: 
    #unsupported operating system detected
    print("Unsupported operating system detected. This script is meant for windows.")
    exit()

# Använd raw string (r"...") så att \P bevaras exakt byte för byte
eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

# Beräkna SHA-256 IOC och skriv ut en klickbar länk till VirusTotal
sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()
print(f"[*] EICAR SHA-256 : {sha256_hash}")
print(f"[*] VirusTotal    : https://www.virustotal.com/gui/file/{sha256_hash}")

#Create a file with the EICAR test string
with open("AV-TEST-NOT-DANGEROUS.txt", "w") as f:
    f.write(eicar_str)
    f.close()

#Waits 3 seconds to give the antivirus time to scan the file
time.sleep(3)
try:
    with open ("AV-TEST-NOT-DANGEROUS.txt", "r") as f:
        file_content = f.read()
        print(file_content)
        f.close()


        if file_content == eicar_str:
            print("[*] File content matches the EICAR test string.")
except:
    print("[!] Error reading the file.")
    print("[!] This could be due to the file being quarantined or deleted by an antivirus program.")
    print("[!] Your AV/EDR solution is working as expected against known threats.")