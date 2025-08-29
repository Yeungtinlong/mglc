using System;
using UnityEngine;

namespace ThinkingSDK.PC.Storage
{
    public class ThinkingSDKFile
    {
        private static string connectorKey = "_";
        public static string GetKey(string prefix,string key)
        {
            return prefix + connectorKey + key;
        }
        public static void SaveData(string prefix, string key, object value)
        {
            SaveData(GetKey(prefix, key), value);
        }
        public static void SaveData(string key, object value)
        {
            if (!string.IsNullOrEmpty(key))
            {
                if (value.GetType() == typeof(int))
                {
                    MainC.save.setInt(key, (int)value);
                }
                else if (value.GetType() == typeof(float))
                {
                    MainC.save.setFloat(key, (float)value);
                }
                else if (value.GetType() == typeof(string))
                {
                    MainC.save.setString(key, (string)value);
                }
                MainC.save.save();
            }
        }
        public static object GetData(string key, Type type)
        {
            if (!string.IsNullOrEmpty(key) && MainC.save.hasKey(key))
            {
                if (type == typeof(int))
                {
                    return MainC.save.getInt(key);
                }
                else if (type == typeof(float))
                {
                    return MainC.save.getFloat(key);
                }
                else if (type == typeof(string))
                {
                    return MainC.save.getString(key);
                }
                MainC.save.save();
            }
            return null;

        }
        public static object GetData(string prefix,string key, Type type)
        {
            key = GetKey(prefix, key);
            return GetData(key, type);
        }

        public static void DeleteData(string key)
        {
            if (!string.IsNullOrEmpty(key))
            {
                if (MainC.save.hasKey(key))
                {
                    MainC.save.delKey(key);
                }
            }
        }
        public static void DeleteData(string prefix,string key)
        {
            key = GetKey(prefix, key);
            DeleteData(key);
        }
    }
}

