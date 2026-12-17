#!/usr/bin/env python3
import platform

system = platform.system()
if system == "Windows":
    #Continue with Windows-specific code
    print("Windows detected. Continuing with Windows-specific code")

elif system == "Linux":
    #Continue with Linux-specific code
    print("Linux detected. Continuing with Linux-specific code")
    (exit)

elif system == "Darwin":
    #Continue with macOS-specific code
    print("macOS detected. Continuing with macOS-specific code")
    (exit)

else: 
    #unsupported operating system detected
    print("Unsupported operating system detected. Exiting.")
    exit()

