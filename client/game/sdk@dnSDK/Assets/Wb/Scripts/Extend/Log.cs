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
        
        public static void Debug(string tag, string message)
        {
            UnityEngine.Debug.Log(Pre + tag + " " + message);
        }
        
        public static void Debug(string message)
        {
            UnityEngine.Debug.Log(Pre + message);
        }

        public static void Debug(string tag, string message, params object[] args)
        {
            UnityEngine.Debug.Log(GetFormatMessageWithTAG(Pre + tag, LogType.DEBUG, message, args));
        }

        public static void Info(string tag, string message, params object[] args)
        {
            string msg = GetFormatMessageWithTAG(Pre + tag, LogType.INFO, message, args);
            UnityEngine.Debug.Log(msg);
        }
        
        public static void Info(string tag, string message)
        {
            string msg = GetFormatMessageWithTAG(Pre + tag, LogType.INFO, message);
            UnityEngine.Debug.Log(msg);
        }

        public static void Warning(string tag, string message, params object[] args)
        {
            string msg = GetFormatMessageWithTAG(Pre + tag, LogType.WARNING, message, args);

            UnityEngine.Debug.LogWarning(msg);
        }
        
        public static void Warning(string tag, string message)
        {
            string msg = GetFormatMessageWithTAG(Pre + tag, LogType.WARNING, message);
            UnityEngine.Debug.LogWarning(msg);
        }

        public static void Error(string tag, string message, params object[] args)
        {
            string msg = GetFormatMessageWithTAG(Pre + tag, LogType.ERROR, message, args);
#if UNITY_EDITOR || (UNITY_WEBGL && DY_MINI_GAME)
            UnityEngine.Debug.Log(msg);
#else
            UnityEngine.Debug.LogError(msg);
#endif
        }
        
        public static void Error(string tag, string message)
        {
#if UNITY_EDITOR || (UNITY_WEBGL && DY_MINI_GAME)
            UnityEngine.Debug.Log(Pre + tag + " " + message);
#else
            UnityEngine.Debug.LogError(Pre + tag + " " + message);
#endif
        }

        private static string GetFormatMessageWithTAG(string tag, LogType logType, string message, params object[] args)
        {
            System.Text.StringBuilder sb = new System.Text.StringBuilder();
            if (message == null)
            {
                message = "";
            }
            sb.Append(logType.ToString()).Append("/").Append(Pre + tag).Append(": ");
            sb.Append(string.Format(message, args));
            return sb.ToString();
        }
    }
    #endregion
}