#if !UNITY_EDITOR && (SHINE_SDK_WECHATMINI || SHINE_SDK_DNSDK)

public class WXLocalSave : ILocalSave
{
    public bool hasKey(string key)
    {
        return WeChatWASM.WX.StorageHasKeySync(key);
    }

    public void delKey(string key)
    {
        WeChatWASM.WX.StorageDeleteKeySync(key);
    }

    public void delKeyAll()
    {
        WeChatWASM.WX.StorageDeleteAllSync();
    }

    public void setBool(string key, bool value)
    {
        WeChatWASM.WX.StorageSetIntSync(key, value ? 1 : 0);
    }

    public bool getBool(string key, bool defaultValue = false)
    {
        return WeChatWASM.WX.StorageGetIntSync(key, defaultValue ? 1 : 0) == 1;
    }

    public void setString(string key, string value)
    {
        WeChatWASM.WX.StorageSetStringSync(key, value);
    }

    public string getString(string key, string defaultValue = "")
    {
        return WeChatWASM.WX.StorageGetStringSync(key, defaultValue);
    }

    public void setInt(string key, int value)
    {
        WeChatWASM.WX.StorageSetIntSync(key, value);
    }

    public int getInt(string key, int defaultValue = 0)
    {
        return WeChatWASM.WX.StorageGetIntSync(key, defaultValue);
    }

    public void setFloat(string key, float value)
    {
        WeChatWASM.WX.StorageSetFloatSync(key, value);
    }

    public float getFloat(string key, float defaultValue = 0)
    {
        return WeChatWASM.WX.StorageGetFloatSync(key, defaultValue);
    }

    public void save()
    {

    }
}
#endif