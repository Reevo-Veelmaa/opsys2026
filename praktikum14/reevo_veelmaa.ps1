# Praktikum 14. Reevo Veelmaa. Kaivita administraatori PowerShellis.
# CIM tagastab objektid; valime aruandesse ainult vajalikud omadused.
$ErrorActionPreference = 'Stop'
$valjund = Join-Path $PSScriptRoot 'reevo_veelmaa.out.txt'
$os = Get-CimInstance Win32_OperatingSystem
$arvuti = Get-CimInstance Win32_ComputerSystem
& {
    '1. Arvuti ja operatsioonisusteem'
    "Arvuti: $env:COMPUTERNAME"
    "PowerShell: $($PSVersionTable.PSVersion)"
    "Windows: $($os.Caption), versioon $($os.Version), build $($os.BuildNumber)"

    "`n2. Vorgukonfiguratsioon"
    Get-CimInstance Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=True' |
        Select-Object Description, @{n='IP';e={$_.IPAddress -join ', '}},
            @{n='Mask';e={$_.IPSubnet -join ', '}},
            @{n='Vaikeluus';e={$_.DefaultIPGateway -join ', '}}, DHCPEnabled, MACAddress |
        Format-List | Out-String -Width 200

    "`n3. Protsessor ja malumaht"
    Get-CimInstance Win32_Processor | ForEach-Object { "CPU: $($_.Name)" }
    'RAM: {0:N2} GiB' -f ($arvuti.TotalPhysicalMemory / 1GB)

    "`n4. Graafikakaart"
    Get-CimInstance Win32_VideoController |
        Select-Object Name, DriverVersion, DriverDate,
            @{n='Eraldusvoime';e={"$($_.CurrentHorizontalResolution) x $($_.CurrentVerticalResolution)"}} |
        Format-List | Out-String -Width 200

    "`n5. Kettad (GB = 1 000 000 000 baiti)"
    Get-Disk | Select-Object Number, FriendlyName, PartitionStyle,
        @{n='Maht_GB';e={[math]::Round($_.Size / 1e9, 2)}} |
        Format-Table -AutoSize | Out-String -Width 200
    $c = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
    'C: vaba ruum: {0:N2} GB' -f ($c.FreeSpace / 1e9)

    "`n6. PCI-seadmete draiverid"
    Get-CimInstance Win32_PnPSignedDriver | Where-Object DeviceID -Like 'PCI\*' |
        Select-Object DeviceName, Manufacturer, DriverVersion |
        Format-Table -AutoSize -Wrap | Out-String -Width 200

    "`n7. Kasutajakontod"
    Get-CimInstance Win32_UserAccount | Select-Object Name, Description, LocalAccount, Disabled |
        Format-Table -AutoSize -Wrap | Out-String -Width 200

    # Uks protsesside hetktommis molema jargmise vastuse jaoks.
    $protsessid = Get-Process
    "`n8. Protsesside arv: $($protsessid.Count)"
    "`n9. Kumme viimati kaivitatud protsessi (uusim ees)"
    $protsessid | Where-Object { $null -ne $_.StartTime } |
        Sort-Object StartTime -Descending | Select-Object -First 10 Name, Id, StartTime |
        Format-Table -AutoSize | Out-String -Width 200

    "`n10. Kuupaev ja kellaaeg"
    Get-Date -Format 'dd.MM.yyyy HH:mm:ss'
} | Out-File -LiteralPath $valjund -Encoding utf8 -Width 200
Write-Host "Tulemus: $valjund"
