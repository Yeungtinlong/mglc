using System;
using System.Diagnostics;
using System.IO;
using ShineEngine;
using UnityEngine;

#if (SHINE_SDK_DNSDK || SHINE_SDK_WECHATMINI)
using WeChatWASM;
public class WxFileLocalSaveHandle : DefaultLocalSaveHandle
    {
        private WXFileSystemManager fs = new WXFileSystemManager();

        /// <summary>
        /// 获取存储路径
        /// </summary>
        /// <param name="playerId"></param>
        /// <param name="isCache"></param>
        /// <returns></returns>
        protected string getSaveDataPath(int playerId, bool isCache)
        {
            if (isCache)
            {
                return Path.Combine(getSavePathPre(playerId), "newOfflinePlayer.bin");
            }

            return Path.Combine(getSavePathPre(playerId), "offlinePlayer.bin");
        }

        /// <summary>
        /// 获取存储路径
        /// </summary>
        /// <param name="playerId"></param>
        /// <param name="isCache"></param>
        /// <returns></returns>
        protected string getSavePathPre(int playerId)
        {
            var path = Path.Combine(WX.env.USER_DATA_PATH, "local", playerId.ToString());

            fs.Access(new AccessParam()
            {
                path = path,
                success = (response => {  }),
                fail = (response =>
                {
                    // UnityEngine.Debug.Log("[wx存档getSavePathPre] fail：" + "code:" + response.errCode + "msg:" +
                    //                       response.errMsg);
                    fs.MkdirSync(path, true);
                }),
                complete = (response =>
                {
                })
            });

            return path;
        }

        public override void deletePlayerData(int playerId, bool isCacheData, Action<bool> call)
        {
            string path = getSaveDataPath(playerId, isCacheData);
            fs.Unlink(new UnlinkParam()
            {
                filePath = path,
                success = (response =>
                {

                    ThreadControl.addMainFunc((() => call?.Invoke(true)));
                }),
                fail = (response =>
                {
                    UnityEngine.Debug.Log("[wx存档deletePlayerData] fail：" +"code:" + response.errCode +"msg:" + response.errMsg);

                    ThreadControl.addMainFunc((() => call?.Invoke(false)));
                })
            });
        }

        public override void savePlayerData(int playerId, bool isCacheData, byte[] bytes, Action<bool> call)
        {
            string path = getSaveDataPath(playerId, isCacheData);
            // Stopwatch sw = new Stopwatch();
            // sw.Start();
            fs.WriteFile(new WriteFileParam()
            {
                filePath = path,
                data = bytes,
                success = (response =>
                {

                    ThreadControl.addMainFunc((() => call?.Invoke(true)));
                }),
                fail = (response =>
                {
                    UnityEngine.Debug.Log("[wx存档savePlayerData] fail：" +"code:" + response.errCode +"msg:" + response.errMsg);

                    ThreadControl.addMainFunc((() => call?.Invoke(true)));
                }),
                complete = (response =>
                {
                    // sw.Stop();
                    // UnityEngine.Debug.Log("[存档] IO写入耗时：" + sw.Elapsed.TotalMilliseconds + "ms 字节数：" + bytes?.Length);
                })
            });
        }

        public override void loadPlayerData(int playerId, bool isCacheData, Action<byte[]> call)
        {
            string path = getSaveDataPath(playerId, isCacheData);
            // Stopwatch sw = new Stopwatch();
            // sw.Start();
            fs.ReadFile(new ReadFileParam()
            {
                filePath = path,
                success = (response =>
                {
                    ThreadControl.addMainFunc((() => call?.Invoke(response.binData)));
                }),
                fail = (response =>
                {
                    ThreadControl.addMainFunc((() => call?.Invoke(null)));
                    UnityEngine.Debug.Log("[wx存档loadPlayerData] fail：" +"code:" + response.errCode +"msg:" + response.errMsg);
                }),
                complete = (response =>
                {
                    // sw.Stop();
                    // UnityEngine.Debug.Log("[存档] IO写入耗时：" + sw.Elapsed.TotalMilliseconds + "ms");
                })
            });
        }
    }
#endif