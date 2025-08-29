/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemHeroResetLogic : ItemLogic
{
    public override void onShow()
    {
        // Ctrl.log("[ItemHeroReset] model 显示完成 ...");
    }

    public void refreshUI(int heroId)
    {
        var heroData = HeroSystemUtils.getHeroDataById(heroId);
        var rewardList = HeroSystemUtils.getHeroResetResList(heroId);
        if (heroData.equipDict.Count > 0)
        {
            foreach (var keyValuePair in heroData.equipDict)
            {
                var rewardData = new RewardData();
                rewardData.rewardType = EnumRewardType.equip;
                rewardData.rewardNum = 1;
                rewardData.equipData = EquipSystemUtils.getEquipDataByUniqueId(keyValuePair.Value);
                rewardList.Add(rewardData);
            }
        }
        model.resList.itemRenderer = (index, item) =>
        {
            (item as ItemRes)?.logic.refreshRewardUI(rewardList[index]);
        };
        model.resList.numItems = rewardList.Count;
    }
}