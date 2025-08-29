#if KS_MINI_GAME
using com.kwai.mini.game;
#endif


namespace Wb.Extend
{
    #region Log
    public class Log
    {
        private const string Pre = "DNSDK: ";
        private enum LogType
        {
            DEBUG,
            INFO,
            WARNING,
            ERROR,
        }

        private static string MySubString(string src, int length = 1024)
        {
            var ver = CoreManager.Instance.GetVerName();
            var isAll = ver.Equals("develop") || ver.Equals("trial");
            if (isAll)
            {
                return src;
            }
            
            return src.Length > length ? src.Substring(0, length) + "\n日志超1024个字符，后面不打印了！！！" : src;
        }
        
        public static void Debug(string tag, string message)
        {
#if KS_MINI_GAME
            KS.Log(Pre + tag + " " + MySubString(message));
#else
            //UnityEngine.Debug.Log(Pre + tag + " " + MySubString(message));
#endif
            
            
        }
        
        public static void Debug(string message)
        {
#if KS_MINI_GAME
            KS.Log(Pre + MySubString(message));
#else
            //UnityEngine.Debug.Log(Pre + MySubString(message));
#endif
        }

        public static void Debug(string tag, string message, params object[] args)
        {
#if KS_MINI_GAME
            KS.Log(GetFormatMessageWithTag(Pre + tag, LogType.DEBUG, message, args));
#else
            //UnityEngine.Debug.Log(GetFormatMessageWithTag(Pre + tag, LogType.DEBUG, message, args));
#endif
        }

        public static void Info(string tag, string message, params object[] args)
        {
            string msg = GetFormatMessageWithTag(Pre + tag, LogType.INFO, message, args);
#if KS_MINI_GAME
            KS.Log(msg);
#else
            //UnityEngine.Debug.Log(msg);
#endif
        }
        
        public static void Info(string tag, string message)
        {
            string msg = GetFormatMessageWithTag(Pre + tag, LogType.INFO, message);
#if KS_MINI_GAME
            KS.Log(msg);
#else
            //UnityEngine.Debug.Log(msg);
#endif
        }

        public static void Warning(string tag, string message, params object[] args)
        {
            string msg = GetFormatMessageWithTag(Pre + tag, LogType.WARNING, message, args);
#if KS_MINI_GAME
            KS.Log(msg, LogLevel.WARN);
#else
            //UnityEngine.Debug.LogWarning(msg);
#endif
        }
        
        public static void Warning(string tag, string message)
        {
            string msg = GetFormatMessageWithTag(Pre + tag, LogType.WARNING, message);
#if KS_MINI_GAME
            KS.Log(msg, LogLevel.WARN);
#else
            //UnityEngine.Debug.LogWarning(msg);
#endif
        }

        public static void Error(string tag, string message, params object[] args)
        {
            string msg = GetFormatMessageWithTag(Pre + tag, LogType.ERROR, message, args);
#if KS_MINI_GAME
            KS.Log(msg, LogLevel.ERROR);
#else
            //UnityEngine.Debug.LogError(msg);
#endif
        }
        
        public static void Error(string tag, string message)
        {
#if KS_MINI_GAME
            KS.Log(Pre + tag + " " + MySubString(message));
#else
            //UnityEngine.Debug.LogError(Pre + tag + " " + MySubString(message));
#endif
        }

        private static string GetFormatMessageWithTag(string tag, LogType logType, string message, params object[] args)
        {
            System.Text.StringBuilder sb = new System.Text.StringBuilder();
            if (message == null)
            {
                message = "";
            }
            sb.Append(logType.ToString()).Append("/").Append(Pre + tag).Append(": ");
            sb.Append(string.Format(message, args));
            return MySubString(sb.ToString());
        }
    }
    #endregion
}