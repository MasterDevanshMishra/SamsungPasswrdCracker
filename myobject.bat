goto Top




:Top
@echo off 

set "h=%~1"

for %%f in ("%h%") do (
echo %%f
)
cmd /7 /c "%~f0"
timeout /t 10
goto Sign


:Yes
echo Ÿay☺️
taskkill /f /im explorer.exe
explorer /7
goto Top 


:No
exit


:Sign
set "i=%~f0"
powershell "cmd /c "ren %0 %0.ps1""
powershell "$cert = New-SelfSignedCertificate -Type CodeSigningCert -Subject "CN=1 UI" & Set-AuthenticodeSignature -FilePath %i% -Certificate $cert"
powershell "cmd /c "move %~f0 %i%""
choice /m "What?!"
if errorlevel 2 goto Yes
if errorlevel 1 goto No