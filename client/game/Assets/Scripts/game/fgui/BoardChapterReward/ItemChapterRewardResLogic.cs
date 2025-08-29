

public partial class ItemChapterRewardResLogic : ItemLogic
{
    // 特效地址
    public string effectUrl = "effects/prefabs/effect_reward_chapter_2.prefab";

    // 地点Id
    public int placeId;

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();

        model.resComp.touchable = false;
        model.resComp.resComp.touchable = false;
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    /// <param name="rewardData"></param>
    /// <param name="state"></param>
    public void refreshUI(RewardData rewardData, int state)
    {
        model.resComp.resComp.nameController.selectedIndex = 1;
        model.resComp.resComp.logic.refreshRewardUI(rewardData);
        model.stateController.selectedIndex = state;
        if (state == 1)
        {
            model.effectComp.logic.loadEffect(effectUrl, () =>
            {
                model.effectComp.logic.playEffect();
            });
        }
        else
        {
            model.effectComp.visible = false;
        }
        
        // 点击
        model.onClick.Set(() =>
        {
            if (state == 1)
            {
                var chapterEvt = EventChapterRewardData.create();
                chapterEvt.type = chapterEvt.receiveType();
                chapterEvt.placeId = placeId;
                chapterEvt.dispatch();
            }
            else
            {
                model.resComp.resComp.logic.onClickRes();
            }    
        });
    }
}