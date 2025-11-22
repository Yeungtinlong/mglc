using System;
using UnityEngine.Scripting;

namespace P8SDKWeChat
{
    [Preserve]
    public class SceneAdShowOption
    {
        [Preserve]
        public class Data
        {
            /// <summary>
            /// 广告展示位置选填
            /// </summary>
            public string adPosition;
        }

        /// <summary>
        /// 插屏广告关闭回调
        /// </summary>
        public Action close { get; set; }

        /// <summary>
        /// 插屏广告加载异常回调
        /// </summary>
        public Action fail { get; set; }

        public Data data;
    }
}