@echo off
title MULTI TOOL  BY:AB7
chcp 65001 >nul
mode con: cols=150 lines=35
:: Enabling ANSI Escape Sequences
Reg.exe add "HKCU\CONSOLE" /v "VirtualTerminalLevel" /t REG_DWORD /d "1" /f  > nul
:MENU
cls
color d
echo.
echo.
echo.
echo.
echo                         █████╗ ██████╗ ███████╗      ███╗   ███╗██╗   ██╗██╗  ████████╗██╗    ████████╗ ██████╗  ██████╗ ██╗    
echo                        ██╔══██╗██╔══██╗╚════██║      ████╗ ████║██║   ██║██║  ╚══██╔══╝██║    ╚══██╔══╝██╔═══██╗██╔═══██╗██║     
echo                        ███████║██████╔╝    ██╔╝█████╗██╔████╔██║██║   ██║██║     ██║   ██║       ██║   ██║   ██║██║   ██║██║     
echo                        ██╔══██║██╔══██╗   ██╔╝ ╚════╝██║╚██╔╝██║██║   ██║██║     ██║   ██║       ██║   ██║   ██║██║   ██║██║     
echo                        ██║  ██║██████╔╝   ██║        ██║ ╚═╝ ██║╚██████╔╝███████╗██║   ██║       ██║   ╚██████╔╝╚██████╔╝███████╗
echo                        ╚═╝  ╚═╝╚═════╝    ╚═╝        ╚═╝     ╚═╝ ╚═════╝ ╚══════╝╚═╝   ╚═╝       ╚═╝    ╚═════╝  ╚═════╝ ╚══════╝
echo.
echo.
echo.
echo                                                  ╔═══════════════════════════════════════════════╗
echo                                                  ║      [1]  General Optimization.               ║
echo                                                  ║      [2]  Windows Optimization.               ║
echo                                                  ║      [3]  Mouse and Keyboard Optimization.    ║
echo                                                  ║      [4]  Memory Optimization.                ║
echo                                                  ║      [5]  GPU Optimization.                   ║
echo                                                  ║      [6]  CPU Optimization.                   ║
echo                                                  ║      [7]  USB Optimization.                   ║
echo                                                  ║      [8]  Power Optimization.                 ║
echo                                                  ║      [9]  Malware Remover.                    ║
echo                                                  ║      [10] Apps Optimization.                  ║
echo                                                  ║      [11] Network Optimization.               ║
echo                                                  ║      [12] Super Cleaner.                      ║
echo                                                  ║      [13] About Me.                           ║
echo                                                  ║      [0]  Exit.                               ║
echo                                                  ╚═══════════════════════════════════════════════╝
echo.
set /p choice=# Choose an option 0-13 :

if "%choice%"=="1" goto general
if "%choice%"=="2" goto windows
if "%choice%"=="3" goto mousekb
if "%choice%"=="4" goto ram
if "%choice%"=="5" goto gpu
if "%choice%"=="6" goto cpu
if "%choice%"=="7" goto usb
if "%choice%"=="8" goto power
if "%choice%"=="9" goto mr
if "%choice%"=="10" goto apps
if "%choice%"=="11" goto network
if "%choice%"=="12" goto clean
if "%choice%"=="13" goto about
if "%choice%"=="0" exit

goto MENU

:general
cls
echo Applying general tweaks...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize" /v StartupDelayInMSec /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v LargeSystemCache /t REG_DWORD /d 1 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v Win32PrioritySeparation /t REG_DWORD /d 38 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ListviewAlphaSelect /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v IconsOnly /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f
sc stop "SysMain"
sc config "SysMain" start=disabled
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338393Enabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabled /t REG_DWORD /d 1 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v Win32PrioritySeparation /t REG_DWORD /d 26 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v DODownloadMode /t REG_DWORD /d 0 /f
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ShellIconOverlayIdentifiers" /f
reg add "HKCU\Control Panel\Desktop" /v WaitToKillAppTimeout /t REG_SZ /d 2000 /f
reg add "HKCU\Control Panel\Desktop" /v HungAppTimeout /t REG_SZ /d 2000 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control" /v WaitToKillServiceTimeout /t REG_SZ /d 2000 /f
pause > nul
cls
goto MENU

:windows
cls
echo Applying Windows tweaks...
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 10 /f
reg add "HKCU\Control Panel\Desktop" /v WaitToKillAppTimeout /t REG_SZ /d 2000 /f
reg add "HKCU\Control Panel\Desktop" /v HungAppTimeout /t REG_SZ /d 1000 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\wuauserv" /v Start /t REG_DWORD /d 4 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v VerboseStatus /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate /t REG_DWORD /d 1 /f
sc stop DiagTrack
sc config DiagTrack start= disabled
sc stop dmwappushsvc
sc config dmwappushsvc start= disabled
reg add "HKLM\Software\Policies\Microsoft\Windows\OneDrive" /v DisableFileSyncNGSC /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 10 /f
reg add "HKCU\Control Panel\Mouse" /v MouseHoverTime /t REG_SZ /d 10 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control" /v WaitToKillServiceTimeout /t REG_SZ /d 2000 /f
reg add "HKCU\Control Panel\Desktop" /v WaitToKillAppTime /t REG_SZ /d 2000 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v AllowGameDVR /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SoftLandingEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SystemPaneSuggestionsEnabled /t REG_DWORD /d 0 /f
pause > nul
cls
goto MENU

:mousekb
cls
echo Optimizing mouse and keyboard...
reg add "HKCU\Control Panel\Mouse" /v MouseHoverTime /t REG_SZ /d 10 /f
reg add "HKCU\Control Panel\Mouse" /v MouseSensitivity /t REG_SZ /d 10 /f
reg add "HKCU\Control Panel\Keyboard" /v KeyboardDelay /t REG_SZ /d 1 /f
reg add "HKCU\Control Panel\Keyboard" /v KeyboardSpeed /t REG_SZ /d 31 /f
pause > nul
cls
goto MENU

:ram
cls
echo Optimizing memory...
wmic computersystem where name="%computername%" set AutomaticManagedPagefile=False
wmic pagefileset where name="C:\\pagefile.sys" set InitialSize=4096,MaximumSize=8192
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v ClearPageFileAtShutdown /t REG_DWORD /d 1 /f
pause > nul
cls
goto MENU

:gpu
cls
echo [1] Optimize AMD GPUs
echo [2] Optimize NVIDIA GPUs
set /p gpuChoice=Choose GPU brand  1  or  2: 
if "%gpuChoice%"=="1" (
  echo Applying AMD GPUs...
  reg add "HKLM\SOFTWARE\AMD\Settings" /v Tessellation /t REG_DWORD /d 0 /f
  reg add "HKLM\SOFTWARE\AMD\Settings" /v ChillEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\amdkmdag" /v EnableUlps /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\DirectX\UserGpuPreferences" /v "C:\Windows\explorer.exe" /t REG_SZ /d "GpuPreference=2;" /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v OverlayTestMode /t REG_DWORD /d 5 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f

)
if "%gpuChoice%"=="2" (
  echo Applying NVIDIA GPUs...
  reg add "HKLM\SYSTEM\CurrentControlSet\Services\nvlddmkm\FTS" /v EnableACPI /t REG_DWORD /d 0 /f
  reg add "HKCU\Software\NVIDIA Corporation\Global" /v ShaderCache /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f
reg add "HKCU\Software\Microsoft\DirectX\UserGpuPreferences" /v "C:\Windows\explorer.exe" /t REG_SZ /d "GpuPreference=2;" /f
del /q /s "%LocalAppData%\NVIDIA\DXCache\*.*"
del /q /s "%LocalAppData%\NVIDIA\GLCache\*.*"
reg add "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v OverlayTestMode /t REG_DWORD /d 5 /f

)
pause > nul
cls
goto end

:cpu
cls
echo [1] AMD CPUs
echo [2] Intel CPUs
set /p cpuChoice=Choose CPU brand 1 or 2: 
if "%cpuChoice%"=="1" (
  echo Applying AMD CPU op ...
  reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v EnergyEstimationEnabled /t REG_DWORD /d 0 /f
  bcdedit /set useplatformclock true
powercfg -setacvalueindex scheme_current sub_processor PERFBOOSTMODE 0
powercfg -setacvalueindex scheme_current sub_processor PROCTHROTTLEMAX 100
bcdedit /set disabledynamictick yes
reg add "HKLM\SYSTEM\CurrentControlSet\Services\amdppm" /v Start /t REG_DWORD /d 4 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-82be-4824-96c1-47b60b740d00\0cc5b647-c1df-4637-891a-dec35c318583" /v "Attributes" /t REG_DWORD /d 0 /f
powercfg -setacvalueindex scheme_current sub_processor CPMINCORES 100
powercfg -setactive scheme_current
)
if "%cpuChoice%"=="2" (
  echo Applying Intel CPU op...
  reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v ProcessorEnergyPerformancePreference /t REG_DWORD /d 0 /f
  bcdedit /set useplatformtick yes
powercfg -setacvalueindex scheme_current sub_processor PERFBOOSTMODE 0
powercfg -setacvalueindex scheme_current sub_processor PROCTHROTTLEMAX 100
bcdedit /set disabledynamictick yes
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-82be-4824-96c1-47b60b740d00\0cc5b647-c1df-4637-891a-dec35c318583" /v "Attributes" /t REG_DWORD /d 0 /f
powercfg -setacvalueindex scheme_current sub_processor CPMINCORES 100
powercfg -setactive scheme_current

)
pause > nul
cls
goto MENU

:usb
cls
echo Applying USB op...
reg add "HKLM\SYSTEM\CurrentControlSet\Services\USBSTOR" /v Start /t REG_DWORD /d 3 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\usbhub\hubg" /v IdleEnable /t REG_DWORD /d 0 /f
for /f "tokens=*" %%a in ('"wmic path Win32_USBHub get DeviceID /value 2^>nul | findstr /i DeviceID"') do (
    set "device=%%a"
    echo Disabling USB power saving for: %%a
    powercfg -setacvalueindex SCHEME_CURRENT SUB_USB USBSELECTIVE SUSPENDSETTING 0 >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Services\USB" /v DisableSelectiveSuspend /t REG_DWORD /d 1 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\HidUsb" /v DisableSelectiveSuspend /t REG_DWORD /d 1 /f
for /f "tokens=*" %%a in ('"reg query HKLM\SYSTEM\CurrentControlSet\Enum\USB"') do (
    reg add "%%a\Device Parameters" /v EnhancedPowerManagementEnabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Control Panel\Mouse" /v MouseSensitivity /t REG_SZ /d 10 /f
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold1 /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold2 /t REG_SZ /d 0 /f
pause > nul
cls
goto MENU

:power
cls
echo Applying power op...
powercfg -setactive SCHEME_MIN
powercfg -h off
powercfg -change -monitor-timeout-ac 0
powercfg -change -disk-timeout-ac 0
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg /change standby-timeout-ac 0
powercfg /change hibernate-timeout-ac 0
pause > nul
cls
goto MENU
 
:mr
echo Starting soon.......
timeout 3 > NUL
cls
if %CD%==C:\ goto DeleteC
if %CD%==D:\ goto DeleteD
if %CD%==E:\ goto DeleteE


:DeleteC
attrib -h -r -s /s /d C:\Windows\Resources\svchost.exe
attrib -h -r -s /s /d C:\Windows\Resources\spoolsv.exe
attrib -h -r -s /s /d C:\Windows\Resources\Themes\explorer.exe
attrib -h -r -s /s /d C:\Windows\Resources\Themes\icsys.icn.exe
wmic process where ExecutablePath='C:\\Windows\\Resources\\svchost.exe' CALL TERMINATE /nointeractive
del /f /A:S C:\Windows\Resources\svchost.exe
del /f C:\Windows\Resources\svchost.exe
wmic process where ExecutablePath='C:\\Windows\\Resources\\Themes\\explorer.exe' CALL TERMINATE /nointeractive
del /f /A:S C:\Windows\Resources\Themes\explorer.exe
del /f C:\Windows\Resources\Themes\explorer.exe
wmic process where ExecutablePath='C:\\Windows\\Resources\\spoolsv.exe' CALL TERMINATE /nointeractive
del /f /A:S C:\Windows\Resources\spoolsv.exe
del /f C:\Windows\Resources\spoolsv.exe
wmic process where ExecutablePath='C:\\Windows\\Resources\\Themes\\icsys.icn.exe' CALL TERMINATE /nointeractive 
del /f /A:S C:\Windows\Resources\Themes\icsys.icn.exe
del /f C:\Windows\Resources\Themes\icsys.icn.exe
wmic process where ExecutablePath='C:\\Windows\\Windows\\Temp\\icsys.icn.exe' CALL TERMINATE /nointeractive
del /f C:\Windows\Windows\Temp\icsys.icn.exe
del /f C:\Windows\Framework\v4.0.30319\icsys.icn.exe
del /f C:\Windows\Platform\4.18.24090.11-0\icsys.icn.exe
wmic process where ExecutablePath='C:\\Windows\\Platform\\4.18.24090.11-0\\icsys.icn.exe' CALL TERMINATE /nointeractive 
del /f C:\Windows\Prefetch\4.18.24090.11-0\icsys.icn.exe
wmic process where ExecutablePath='C:\\Windows\\Prefetch\\4.18.24090.11-0\\icsys.icn.exe' CALL TERMINATE /nointeractive 

goto checkC

:DeleteD
attrib -h -r -s /s /d D:\Windows\Resources\svchost.exe
attrib -h -r -s /s /d D:\Windows\Resources\spoolsv.exe
attrib -h -r -s /s /d D:\Windows\Resources\Themes\explorer.exe
attrib -h -r -s /s /d D:\Windows\Resources\Themes\icsys.icn.exe
wmic process where ExecutablePath='D:\\Windows\\Resources\\svchost.exe' CALL TERMINATE /nointeractive
del /f /A:S D:\Windows\Resources\svchost.exe
del /f D:\Windows\Resources\svchost.exe
wmic process where ExecutablePath='D:\\Windows\\Resources\\Themes\\explorer.exe' CALL TERMINATE /nointeractive
del /f /A:S D:\Windows\Resources\Themes\explorer.exe
del /f D:\Windows\Resources\Themes\explorer.exe
wmic process where ExecutablePath='D:\\Windows\\Resources\\spoolsv.exe' CALL TERMINATE /nointeractive
del /f /A:S D:\Windows\Resources\spoolsv.exe
del /f D:\Windows\Resources\spoolsv.exe
wmic process where ExecutablePath='D:\\Windows\\Resources\\Themes\\icsys.icn.exe' CALL TERMINATE /nointeractive 
del /f /A:S D:\Windows\Resources\Themes\icsys.icn.exe
del /f D:\Windows\Resources\Themes\icsys.icn.exe
goto checkD

:DeleteE
attrib -h -r -s /s /d E:\Windows\Resources\svchost.exe
attrib -h -r -s /s /d E:\Windows\Resources\spoolsv.exe
attrib -h -r -s /s /d E:\Windows\Resources\Themes\explorer.exe
attrib -h -r -s /s /d E:\Windows\Resources\Themes\icsys.icn.exe
wmic process where ExecutablePath='E:\\Windows\\Resources\\svchost.exe' CALL TERMINATE /nointeractive
del /f /A:S E:\Windows\Resources\svchost.exe
del /f E:\Windows\Resources\svchost.exe
wmic process where ExecutablePath='E:\\Windows\\Resources\\Themes\\explorer.exe' CALL TERMINATE /nointeractive
del /f /A:S E:\Windows\Resources\Themes\explorer.exe
del /f E:\Windows\Resources\Themes\explorer.exe
wmic process where ExecutablePath='E:\\Windows\\Resources\\spoolsv.exe' CALL TERMINATE /nointeractive
del /f /A:S E:\Windows\Resources\spoolsv.exe
del /f E:\Windows\Resources\spoolsv.exe
wmic process where ExecutablePath='E:\\Windows\\Resources\\Themes\\icsys.icn.exe' CALL TERMINATE /nointeractive 
del /f /A:S E:\Windows\Resources\Themes\icsys.icn.exe
del /f E:\Windows\Resources\Themes\icsys.icn.exe
goto checkE

:checkC
if exist C:\Windows\Resources\svchost.exe goto DeleteC
if exist C:\Windows\Resources\spoolsv.exe goto DeleteC
if exist C:\Windows\Resources\Themes\explorer.exe goto DeleteC
if exist C:\Windows\Resources\Themes\icsys.icn.exe goto DeleteC
goto end

:checkD
if exist D:\Windows\Resources\svchost.exe goto DeleteD
if exist D:\Windows\Resources\spoolsv.exe goto DeleteD
if exist D:\Windows\Resources\Themes\explorer.exe goto DeleteD
if exist D:\Windows\Resources\Themes\icsys.icn.exe goto DeleteD
goto end

:checkE
if exist E:\Windows\Resources\svchost.exe goto DeleteE
if exist E:\Windows\Resources\spoolsv.exe goto DeleteE
if exist E:\Windows\Resources\Themes\explorer.exe goto DeleteE
if exist E:\Windows\Resources\Themes\icsys.icn.exe goto DeleteE

:end

cls 

goto MENU

:apps
cls
echo Applying app tweaks...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabled /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v CortanaConsent /t REG_DWORD /d 0 /f
powershell -command "Get-AppxPackage *3dbuilder* | Remove-AppxPackage"
powershell -command "Get-AppxPackage *zune* | Remove-AppxPackage"
powershell -command "Get-AppxPackage *solitairecollection* | Remove-AppxPackage"
pause > nul
cls
goto MENU

:network
cls
echo [1] Ethernet optimizer
echo [2] Wi-Fi optimizer
set /p netChoice=Choose network type 1 or 2: 
if "%netChoice%"=="1" (
  echo Applying Ethernet ...
  netsh interface tcp set global autotuninglevel=normal
  netsh interface tcp set global chimney=enabled
  netsh interface tcp set global netdma=enabled
)
if "%netChoice%"=="2" (
  echo Applying Wi-Fi ...
  netsh wlan set autoconfig enabled=no interface=Intel(R) Dual Band Wireless-AC 8265
  netsh wlan set profileparameter name=Intel(R) Dual Band Wireless-AC 8265 connectionmode=auto
)
pause > nul
cls
goto MENU

:clean
cls
echo Cleaning system...
del /s /f /q %windir%\temp\*.*    
rd /s /q %windir%\temp    
md %windir%\temp    
del /s /f /q %windir%\Prefetch\*.*    
rd /s /q %windir%\Prefetch    
md %windir%\Prefetch    
del /s /f /q %windir%\system32\dllcache\*.*    
rd /s /q %windir%\system32\dllcache    
md %windir%\system32\dllcache    
del /s /f /q "%SysteDrive%\Temp"\*.*    
rd /s /q "%SysteDrive%\Temp"    
md "%SysteDrive%\Temp"    
del /s /f /q %temp%\*.*    
rd /s /q %temp%    
md %temp%    
del /s /f /q "%USERPROFILE%\Local Settings\History"\*.*    
rd /s /q "%USERPROFILE%\Local Settings\History"    
md "%USERPROFILE%\Local Settings\History"    
del /s /f /q "%USERPROFILE%\Local Settings\Temporary Internet Files"\*.*    
rd /s /q "%USERPROFILE%\Local Settings\Temporary Internet Files"    
md "%USERPROFILE%\Local Settings\Temporary Internet Files"    
del /s /f /q "%USERPROFILE%\Local Settings\Temp"\*.*    
rd /s /q "%USERPROFILE%\Local Settings\Temp"    
md "%USERPROFILE%\Local Settings\Temp"    
del /s /f /q "%USERPROFILE%\Recent"\*.*    
rd /s /q "%USERPROFILE%\Recent"    
md "%USERPROFILE%\Recent"    
del /s /f /q "%USERPROFILE%\Cookies"\*.*    
rd /s /q "%USERPROFILE%\Cookies"    
md "%USERPROFILE%\Cookies"
del /f /s /q %TEMP%\*
del /f /s /q C:\Windows\Temp\*
del /f /s /q %SystemRoot%\Prefetch\*
del /f /q "%APPDATA%\Microsoft\Windows\Recent\*"
del /f /q "%APPDATA%\Microsoft\Windows\Explorer\thumbcache_*.db"
pause > nul
cls 
goto MENU

:about
cls
echo.
color 2
echo ╔══════════ ABOUT ME ═════════╗
echo ║ MULTI TOOL v1               ║
echo ║ AB7                         ║
echo ║ DM:                         ║
echo ║ . Discord:                  ║
echo ║ . Email:                    ║
echo ╚═════════════════════════════╝
pause
goto MENU

:MENU
cls
echo.
echo Done.
pause
goto MENU


