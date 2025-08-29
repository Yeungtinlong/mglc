public partial class ItemBattleArenaChapterBtnLogic : ItemLogic
{
    // 特效地址
    public string effectUrl = "effects/prefabs/effect_reward_chapter_1.prefab";
    
    public override void onRefreshData()
    {
        base.onRefreshData();

        model.effectComp.logic.loadEffect(effectUrl);
        
        refreshUI();
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    public void refreshUI()
    {
        bool flag = AdventureSystemUtils.isChapterRewardCanReceive();
        if (flag)
        {
            model.effectComp.visible = true;
            model.effectComp.logic.playEffect();
        }
        else
        {
            model.effectComp.visible = false;
        }
    }
}