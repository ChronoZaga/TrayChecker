# TrayChecker

Makes Windows 11 show every icon in the system tray, so none are hidden behind the **^** arrow.

## Usage

Double-click `TrayChecker.exe`. It runs, does its job, and closes without showing anything. Your tray icons should appear right away.

- No install, and no admin rights needed.
- Nothing extra to download: it uses the .NET Framework that's already part of Windows.
- The setting is per user. So it only applies to your user account.
- Windows hides each new app's tray icon the first time that app runs. Run TrayChecker again to show those too.

## What it does

TrayChecker turns on every app in **Settings > Personalization > Taskbar > Other system tray icons**. It does this by setting `IsPromoted` to `1` for every app listed under `HKEY_CURRENT_USER\Control Panel\NotifyIconSettings`.

That's the same as this PowerShell one-liner:

```powershell
Set-ItemProperty -Path "HKCU:\Control Panel\NotifyIconSettings\*" -Name IsPromoted -Value 1
```

I like building small, handy EXEs for myself, so I'm sharing this one. The source is all in `TrayChecker.cs` if you're curious.

## Building it yourself

Download `TrayChecker.cs`, `TrayChecker.ico` and `TrayChecker-Build.bat` into the same folder, then run `TrayChecker-Build.bat`. It uses the C# compiler that comes with Windows, so you don't need Visual Studio or the .NET SDK.

## Exit codes

| Code | Meaning |
|------|---------|
| 0 | All tray icons set to show |
| 1 | Some icons couldn't be updated |
| 2 | The `NotifyIconSettings` registry key wasn't found |
| 3 | The registry key couldn't be opened for changes |
