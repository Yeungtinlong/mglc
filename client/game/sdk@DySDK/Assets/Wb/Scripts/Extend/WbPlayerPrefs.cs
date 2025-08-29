
using UnityEngine;

namespace Wb.Extend
{
    /// <summary>
    ///   <para>`WbPlayerPrefs` is a class that stores Player preferences between game sessions. It can store string, float and integer values into the user’s platform registry.</para>
    /// </summary>
    public class WbPlayerPrefs
    {
        /// <summary>
        /// <para>Sets a single integer value for the preference identified by the given key. You can use WbPlayerPrefs.GetInt to retrieve this value.</para>
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public static void SetInt(string key, int value)
        {
#if DY_MINI_GAME
            StarkSDKSpace.StarkSDK.API.PlayerPrefs.SetInt(key, value);
#else
            PlayerPrefs.SetInt(key, value);
#endif
        }

        /// <summary>
        ///   <para>Returns the value corresponding to key in the preference file if it exists.</para>
        /// </summary>
        /// <param name="key"></param>
        /// <param name="defaultValue"></param>
        public static int GetInt(string key, int defaultValue = 0)
        {
#if DY_MINI_GAME
            return StarkSDKSpace.StarkSDK.API.PlayerPrefs.GetInt(key, defaultValue);
#else
            return PlayerPrefs.GetInt(key, defaultValue);
#endif
        }

        /// <summary>
        ///   <para>Sets the float value of the preference identified by the given key. You can use WbPlayerPrefs.GetFloat to retrieve this value.</para>
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public static void SetFloat(string key, float value)
        {
#if DY_MINI_GAME
            StarkSDKSpace.StarkSDK.API.PlayerPrefs.SetFloat(key, value);
#else
            PlayerPrefs.SetFloat(key, value);
#endif
        }

        /// <summary>
        ///   <para>Returns the value corresponding to key in the preference file if it exists.</para>
        /// </summary>
        /// <param name="key"></param>
        /// <param name="defaultValue"></param>
        public static float GetFloat(string key, float defaultValue = 0.0f)
        {
#if DY_MINI_GAME
            return StarkSDKSpace.StarkSDK.API.PlayerPrefs.GetFloat(key, defaultValue);
#else
            return PlayerPrefs.GetFloat(key, defaultValue);
#endif
        }

        /// <summary>
        ///   <para>Sets a single string value for the preference identified by the given key. You can useWbPlayerPrefs.GetString to retrieve this value.</para>
        /// </summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        public static void SetString(string key, string value)
        {
#if DY_MINI_GAME
            StarkSDKSpace.StarkSDK.API.PlayerPrefs.SetString(key, value);
#else
            PlayerPrefs.SetString(key, value);
#endif
        }

        /// <summary>
        ///   <para>Returns the value corresponding to key in the preference file if it exists.</para>
        /// </summary>
        /// <param name="key"></param>
        /// <param name="defaultValue"></param>
        public static string GetString(string key, string defaultValue = "")
        {
#if DY_MINI_GAME
            return StarkSDKSpace.StarkSDK.API.PlayerPrefs.GetString(key, defaultValue);
#else
            return PlayerPrefs.GetString(key, defaultValue);
#endif
        }

        /// <summary>
        ///   <para>Returns true if the given key exists in WbPlayerPrefs, otherwise returns false.</para>
        /// </summary>
        /// <param name="key"></param>
        public static bool HasKey(string key)
        {
#if DY_MINI_GAME
            return StarkSDKSpace.StarkSDK.API.PlayerPrefs.HasKey(key);
#else
            return PlayerPrefs.HasKey(key);
#endif
        }

        /// <summary>
        ///   <para>Removes the given key from the WbPlayerPrefs. If the key does not exist, DeleteKey has no impact.</para>
        /// </summary>
        /// <param name="key"></param>
        public static void DeleteKey(string key)
        {
#if DY_MINI_GAME
            StarkSDKSpace.StarkSDK.API.PlayerPrefs.DeleteKey(key);
#else
            PlayerPrefs.DeleteKey(key);
#endif
        }

        /// <summary>
        ///   <para>Removes all keys and values from the preferences. Use with caution.</para>
        /// </summary>
        public static void DeleteAll()
        {
#if DY_MINI_GAME
            StarkSDKSpace.StarkSDK.API.PlayerPrefs.DeleteAll();
#else
            PlayerPrefs.DeleteAll();
#endif
        }

        /// <summary>
        ///   <para>Writes all modified preferences to disk.</para>
        /// </summary>
        public static void Save()
        {
#if DY_MINI_GAME
            StarkSDKSpace.StarkSDK.API.PlayerPrefs.Save();
#else
            PlayerPrefs.Save();
#endif
        }
    }
}
