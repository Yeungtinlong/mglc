using ShineEngine;

public partial class EventChapterData : BaseSystemEvt
{
    // 类型 1前往最新章节 2领取关卡奖励
    public int type;

    // id
    public int id;

    // 关卡
    public int level;
    
    // 奖励
    public SList<RewardData> rewardList;
    
    public override void onUse()
    {
        base.onUse();

        type = 0;
        id = 0;
        level = 0;
        rewardList = null;
    }

    /// <summary>
    /// 前往章节
    /// </summary>
    /// <returns></returns>
    public int goChapterType()
    {
        return 1;
    }
    public bool isGoChapter()
    {
        return type == goChapterType();
    }

    /// <summary>
    /// 领取关卡奖励
    /// </summary>
    /// <returns></returns>
    public int receiveLevelRewardType()
    {
        return 2;
    }
    public bool isReceiveLevelReward()
    {
        return type == receiveLevelRewardType();
    }
}