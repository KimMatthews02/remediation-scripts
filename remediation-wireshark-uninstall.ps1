<#

.SYNOPSIS
    Removes outdated Wireshark installations from Windows endpoints.

.DESCRIPTION
    This script was used during a vulnerability remediation cycle to address
    Tenable findings related to outdated Wireshark versions. Wireshark was
    identified as a critical/high vulnerability due to known CVEs in older builds.
    Script silently uninstalls any detected Wireshark installation and logs the result.

.CONTEXT
    Used in: Vulnerability Management Program (Lab Environment)
    Target OS: Windows Server 2019 (Azure VM)
    Triggered by: Tenable scan findings, CVSS Score 7.8+
    Verified by: Follow-up authenticated scan showing 0 remaining instances

.NOTES
    Author: Kim Matthews
    Date: Sept 08, 2024
    Reference: https://github.com/KimMatthews02/vulnerability-management-program

#>
 
 # Define the variables
$wiresharkDisplayName = "Wireshark 2.2.1 (64-bit)"
$uninstallerPath = "$env:ProgramFiles\Wireshark\uninstall.exe"
$silentUninstallSwitch = "/S"

# Function to check if Wireshark is installed
function Is-WiresharkInstalled {
    return Test-Path -Path $uninstallerPath
}

# Function to uninstall Wireshark
function Uninstall-Wireshark {
    if (Is-WiresharkInstalled) {
        Write-Output "Uninstalling Wireshark..."
        & $uninstallerPath $silentUninstallSwitch
        Write-Output "$($wiresharkDisplayName) has been uninstalled."
    } else {
        Write-Output "$($wiresharkDisplayName) is not installed."
    }
}

# Execute the uninstall function
Uninstall-Wireshark
 
