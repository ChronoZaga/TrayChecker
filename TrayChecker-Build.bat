@echo off
setlocal
cd /d "%~dp0"
set VERSION=2.0
set CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe

if not exist "%CSC%" (
    echo C# compiler not found: %CSC%
    goto fail
)

> Version.cs echo [assembly: System.Reflection.AssemblyTitle("TrayChecker")]
>> Version.cs echo [assembly: System.Reflection.AssemblyProduct("TrayChecker")]
>> Version.cs echo [assembly: System.Reflection.AssemblyVersion("%VERSION%.0.0")]
>> Version.cs echo [assembly: System.Reflection.AssemblyFileVersion("%VERSION%.0.0")]

echo Compiling TrayChecker v%VERSION%...
"%CSC%" /nologo /target:winexe /platform:x64 /optimize+ /win32icon:TrayChecker.ico /out:TrayChecker.exe TrayChecker.cs Version.cs
if errorlevel 1 goto fail

del Version.cs
echo.
echo Built TrayChecker.exe v%VERSION%
pause
exit /b 0

:fail
del Version.cs 2>nul
echo.
echo Build failed.
pause
exit /b 1
