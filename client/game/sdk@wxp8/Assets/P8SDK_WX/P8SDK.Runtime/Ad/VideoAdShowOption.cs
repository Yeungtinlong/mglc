using System;
using UnityEngine.Scripting;

namespace P8SDKWeChat
{
    [Preserve]
    public class VideoAdShowFailCallbackResult
    {
        public string err;
    }

    [Preserve]
    public class VideoAdShowOption
    {
        [Preserve]
        public class Data
        {
            /// <summary>
            /// 广告展示位置选填
            /// </summary>
            public string adPosition;
        }

        public Data data = new Data();

        /// <summary>
        /// 激励广告视频观看完毕回调
        /// </summary>
        public Action success { get; set; }

        /// <summary>
        /// 激励广告视频没看完回调
        /// </summary>
        public Action close { get; set; }

        /// <summary>
        /// 激励广告播放异常回调
        /// </summary>
        public Action<VideoAdShowFailCallbackResult> fail;
    }
}