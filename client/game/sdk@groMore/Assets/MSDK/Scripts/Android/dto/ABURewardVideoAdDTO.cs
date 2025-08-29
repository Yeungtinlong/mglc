
namespace ByteDance.Union
{
    using UnityEngine;
//#if UNITY_ANDROID
#if !UNITY_EDITOR && UNITY_ANDROID
    using System;
    using System.Collections.Generic;
    using System.Runtime.InteropServices;

    /// <summary>
    /// 激励视频广告参数构建类
    /// Douyin share dto.
    /// </summary>
    public sealed class ABURewardVideoAdDTO : ABUBaseConfigAdDTO
    {
        private bool disposed;

        public string userID;
        public string rewardName;
        public int rewardAmount;
        public string extra; 
        public bool isShowDownloadBar;

        public ABURewardVideoAdDTO()
        {

        }

        ~ABURewardVideoAdDTO()
        {
            this.Dispose(false);
        }

        public void Dispose()
            {
                this.Dispose(true);
                GC.SuppressFinalize(this);
            }

        public void Dispose(bool disposing)
        {
            if (this.disposed)
            {
                return;
            }

            this.disposed = true;
        }

        public void SetUserID(string userID)
        {
            this.userID = userID;
        }

        public void SetRewardName(string rewardName)
        {
            this.rewardName = rewardName;
        }

        public void SetRewardAmount(int rewardAmount)
        {
            this.rewardAmount = rewardAmount;
        }

        public void SetExtra(string extra)
        {
            this.extra = extra;
        }

        public void SetShowDownloadBar(bool isShowDownloadBar)
        {
            this.isShowDownloadBar = isShowDownloadBar;
        }

    }
#endif
}
