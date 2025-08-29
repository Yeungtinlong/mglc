using System;
using System.Collections.Generic;
using System.IO;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;
using UnityEngine;

namespace ByteDance.Union
{
    public class LGEditorHttpNetwork
    {
        private const string OhayooHost = "https://ohayoo.cn";
        // private const string OhayooHost = "https://sandbox-sdk.ohayoo.cn";
        // private const string OhayooHost = "https://ohayoo-boe.bytedance.net";
        private const string InitFileUrl = "/game_sdk/light_game/light_game_init_file";

        private static readonly HttpClient HttpClient;

        static LGEditorHttpNetwork()
        {
            HttpClient = new HttpClient {Timeout = TimeSpan.FromMilliseconds(5 * 1000)};
        }
        public static async Task<HttpResponseMessage> Download(string secretKey,string packageName,string savePath)
        {
            var timestamp = Timestamp();
            HttpContent postContent = new FormUrlEncodedContent(new Dictionary<string, string>()
            {
                {"package", packageName},
                {"timestamp", timestamp},
                {"sign", Sign(packageName, timestamp, secretKey)}
            });
        
            Log.D("发起请求");
            try
            {
                HttpResponseMessage resp = await HttpClient.PostAsync(OhayooHost + InitFileUrl, postContent);
                Debug.Log("结束请求");
                if (resp.StatusCode == HttpStatusCode.OK)
                {
                    Log.D($"请求成功:{resp.StatusCode}");
                    var result = await resp.Content.ReadAsStringAsync();
                    Log.D($"读取成功:{result}");
                    File.WriteAllText(savePath,result,Encoding.UTF8);
                }
                return resp;
            }
            catch (Exception e)
            {
                Log.E(e.StackTrace);
                return null;
            }
        }
        
        private static string Timestamp()
        {
            System.DateTime startTime = TimeZone.CurrentTimeZone.ToLocalTime(new System.DateTime(1970, 1, 1)); // 当地时区
            long timeStamp = (long)(DateTime.Now - startTime).TotalSeconds; // 相差秒数
            return timeStamp.ToString();
        }
        private static string Sign(string package,string timestamp,string secret)
        {
            var input = $"package={package}&timestamp={timestamp}{secret}";
            var md5 = CreateMD5(input);
            return md5;
        }
        private static string CreateMD5(string input)
        {
            // Use input string to calculate MD5 hash
            using (System.Security.Cryptography.MD5 md5 = System.Security.Cryptography.MD5.Create())
            {
                byte[] inputBytes = System.Text.Encoding.ASCII.GetBytes(input);
                byte[] hashBytes = md5.ComputeHash(inputBytes);
        
                // Convert the byte array to hexadecimal string
                StringBuilder sb = new StringBuilder();
                for (int i = 0; i < hashBytes.Length; i++)
                {
                    sb.Append(hashBytes[i].ToString("x2"));
                }
                return sb.ToString();
            }
        }
    }
}