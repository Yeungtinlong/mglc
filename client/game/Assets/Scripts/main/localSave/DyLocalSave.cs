using System;
#if !UNITY_EDITOR && DY_MINI_GAME
using StarkSDKSpace;

public class DyLocalSave : ILocalSave
{
    public bool hasKey(string key)
    {

        return Wb.Extend.WbPlayerPrefs.HasKey(Convert.ToString(key));
    }

    public void delKey(string key)
    {
        Wb.Extend.WbPlayerPrefs.DeleteKey(key);
    }

    public void delKeyAll()
    {
        Wb.Extend.WbPlayerPrefs.DeleteAll();
    }

    public void setBool(string key, bool value)
    {
        Wb.Extend.WbPlayerPrefs.SetInt(Convert.ToString(key),value ? 1 : 0);
    }

    public bool getBool(string key, bool defaultValue = false)
    {
        return Wb.Extend.WbPlayerPrefs.GetInt(Convert.ToString(key))==1;
    }

    public void setString(string key, string value)
    {
        Wb.Extend.WbPlayerPrefs.SetString(key.ToString(),value);
    }

    public string getString(string key, string defaultValue = "")
    {
        return Wb.Extend.WbPlayerPrefs.GetString(key.ToString(),defaultValue);
    }

    public void setInt(string key, int value)
    {
        Wb.Extend.WbPlayerPrefs.SetInt(Convert.ToString(key),value);
    }

    public int getInt(string key, int defaultValue = 0)
    {
        return Wb.Extend.WbPlayerPrefs.GetInt(Convert.ToString(key),defaultValue);
    }

    public void setFloat(string key, float value)
    {
        Wb.Extend.WbPlayerPrefs.SetFloat(Convert.ToString(key),value);
    }

    public float getFloat(string key, float defaultValue = 0)
    {
        return Wb.Extend.WbPlayerPrefs.GetFloat(Convert.ToString(key),defaultValue);
    }

    public void save()
    {
        Wb.Extend.WbPlayerPrefs.Save();
    }
}
#endif