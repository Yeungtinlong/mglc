using UnityEngine;

public partial class ItemMainLevelRewardInfoLogic : ItemLogic
{
    /// <summary>
    /// 显示奖励
    /// </summary>
    /// <param name="level">等级</param>
    /// <param name="star">星数</param>
    public void showReward(int level, int star, Vector2 posVec)
    {
        model.visible = true;
        var levelConfig = GLevelConfig.getG(level);

        var rewardArr = levelConfig.reward1[star - 1];
        model.rewardInfoList.itemRenderer = (index, item) =>
        {
            var rewardConfig = GRewardConfig.getG(rewardArr[index]);
            var itemConfig = GItemConfig.getG(rewardConfig.packShow[0][0]);
            var itemReward = item as ItemReward;
            itemReward.iconLoader.url = itemConfig.icon1;
            itemReward.bgLoader.url = GQualityConfig.getG(itemConfig.quality).boxPath;
            itemReward.numLb.text = rewardConfig.packShow[0][1].ToString();
            
            itemReward.onClick.Set(() =>
            {
                BoardResDetailLogic.show(new BoardResDetailData()
                {
                    resId = itemConfig.id,
                });
            });
        };
        model.rewardInfoList.numItems = rewardArr.Length;
        model.rewardInfoList.ResizeToFit();
        
        model.position = posVec;
    }

    /// <summary>
    /// 隐藏奖励
    /// </summary>
    public void hideReward()
    {
        model.visible = false;
    }

    /// <summary>
    /// 是否显示
    /// </summary>
    /// <returns></returns>
    public bool isShow()
    {
        return model.visible;
    }
}