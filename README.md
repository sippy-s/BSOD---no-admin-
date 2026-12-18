# Windows Hard Error – BSOD Demonstration

## Overview

This project is a Windows Batch and PowerShell script that uses C# interoperability to communicate with low-level Windows Native APIs.

Its primary purpose is to demonstrate how Windows handles critical system errors through native system functions.

**Important:** This is not a visual BSOD simulator. Under certain conditions, executing the script may trigger a real Windows system crash.

## Technologies Used

- **Batch:** Script initialization and PowerShell execution.
- **PowerShell:** Runtime execution and C# compilation.
- **C#:** Access to native Windows functions.
- **Windows Native API:** Interaction with low-level system error-handling mechanisms.

## Native APIs

### RtlAdjustPrivilege

A Windows Native API function used to adjust privileges associated with a process or thread.

### NtRaiseHardError

A Windows Native API function used to raise a hard error and request a system-defined response.

## How It Works

The script follows this general sequence:

1. Initializes the Batch environment.
2. Extracts and executes the embedded PowerShell code.
3. Defines C# methods for accessing Windows Native APIs.
4. Attempts to adjust the required system privilege.
5. Invokes the native hard-error mechanism.
6. Reports the returned status if execution continues.

## Requirements

- Windows operating system
- Windows PowerShell
- .NET Framework support for `Add-Type`
- Appropriate system permissions

## Security Warning

**This script can cause an actual Windows system crash.**

Potential consequences include:

- Unexpected system interruption.
- Loss of unsaved work.
- Data corruption in certain circumstances.
- Unexpected behavior depending on Windows version and system configuration.

Do not execute this script on your primary computer or a system containing important data.

## Limitations

- Native API behavior can vary between Windows versions.
- Successful privilege adjustment does not guarantee a particular system response.
- The script does not guarantee that Windows will recover without problems.
- A successful API call does not necessarily mean that a BSOD occurred.

## Disclaimer

This project is intended for educational research into Windows Native APIs and operating-system error handling.

The author assumes no responsibility for data loss, system instability, or damage resulting from execution.

---

**Project:** Windows Hard Error – BSOD Demonstration  
**Language:** Batch / PowerShell / C#  
**Platform:** Microsoft Windows  
**Category:** Windows Internals / Native API Research
