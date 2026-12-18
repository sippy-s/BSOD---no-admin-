@echo off
setlocal
set "SRC=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$t=[IO.File]::ReadAllText($env:SRC); $m='#'+'PS_START'; Invoke-Expression ($t.Substring($t.LastIndexOf($m)+$m.Length))"
exit /b
#PS_START
$src = @"
using System;
using System.Runtime.InteropServices;

public static class HardErrorBsod
{
    [DllImport("ntdll.dll")]
    public static extern uint RtlAdjustPrivilege(int Privilege, bool bEnablePrivilege, bool IsThreadPrivilege, out bool PreviousValue);

    [DllImport("ntdll.dll")]
    public static extern uint NtRaiseHardError(uint ErrorStatus, uint NumberOfParameters, uint UnicodeStringParameterMask, IntPtr Parameters, uint ValidResponseOption, out uint Response);

    public static uint Kill()
    {
        bool oldValue;
        uint response;
        uint privilegeStatus = RtlAdjustPrivilege(19, true, false, out oldValue); // SeShutdownPrivilege
        uint status = NtRaiseHardError(0xC0000022u, 0, 0, IntPtr.Zero, 6, out response); // OptionShutdownSystem
        return status;
    }
}
"@

Add-Type -TypeDefinition $src -ErrorAction Stop
$status = [HardErrorBsod]::Kill()

Write-Host ("Hard-error did not crash the system (status 0x{0:X8})." -f $status)
Read-Host "Press Enter to close"
