
namespace ByteDance.Union
{
    using UnityEngine;
#if UNITY_EDITOR || (!UNITY_ANDROID && !UNITY_IOS)

    /// <summary>
    /// 激励视频 广告参数构造类
    /// LG Reward video ad dto.
    /// </summary>
    public sealed class ABURewardVideoAdDTO : ABUBaseConfigAdDTO
    {
        /// <summary>
        /// Sets the user identifier.
        /// </summary>
        /// <param name="userID">User identifier.</param>
        public void SetUserID(string userID)
        {
        }

        /// <summary>
        /// Sets the name of the reward.
        /// </summary>
        /// <param name="rewardName">Reward name.</param>
        public void SetRewardName(string rewardName)
        {
        }

        /// <summary>
        /// Sets the reward amount.
        /// </summary>
        /// <param name="rewardAmount">Reward amount.</param>
        public void SetRewardAmount(int rewardAmount)
        {
        }

        /// <summary>
        /// Sets the extra.
        /// </summary>
        /// <param name="extra">Extra.</param>
        public void SetExtra(string extra)
        {
        }

        /// <summary>
        /// Sets if show the downloadBar.
        /// </summary>
        /// <param isShowDownloadBar="bool">Extra.</param>
        public void SetShowDownloadBar(bool isShowDownloadBar)
        {
        }

    }
#endif
}
