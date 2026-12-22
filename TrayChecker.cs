using System;
using Microsoft.Win32;

static class TrayChecker
{
    const string NotifyIconSettings = @"Control Panel\NotifyIconSettings";

    static int Main()
    {
        try
        {
            using (RegistryKey root = Registry.CurrentUser.OpenSubKey(NotifyIconSettings, true))
            {
                if (root == null)
                    return 2;

                int errors = 0;
                foreach (string name in root.GetSubKeyNames())
                {
                    try
                    {
                        using (RegistryKey icon = root.OpenSubKey(name, true))
                        {
                            if (icon == null)
                                continue;

                            object value = icon.GetValue("IsPromoted");
                            if (!(value is int) || (int)value != 1)
                                icon.SetValue("IsPromoted", 1, RegistryValueKind.DWord);
                        }
                    }
                    catch (Exception)
                    {
                        errors++;
                    }
                }
                return errors == 0 ? 0 : 1;
            }
        }
        catch (Exception)
        {
            return 3;
        }
    }
}
