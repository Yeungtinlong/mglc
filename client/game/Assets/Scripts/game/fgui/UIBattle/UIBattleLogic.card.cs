/// <summary>
/// 炮台
/// </summary>
public partial class UIBattleLogic : BaseLogic
{
    public void onCardShow()
    {
        model.contentComp.cardComp.visible = false;
    }

    public void onCardBindUIEvent()
    {
        model.contentComp.cardComp.changeBtn.onClick.Set(() =>
        {
            hideCard();
        });
        
        // 查看战斗信息
        model.contentComp.cardComp.viewBtn.onClick.Set(() =>
        {
            viewInfoHideCard();
            showViewInfo();
        });
    }

    /// <summary>
    /// 显示卡牌界面
    /// </summary>
    public void showCard()
    {
        model.contentComp.cardComp.visible = true;

        // 暂停战斗
        pauseBattle();
        
        // 隐藏战斗UI
        selectCardBattleUI(false);
    }

    /// <summary>
    /// 隐藏卡牌界面
    /// </summary>
    /// <param name="showBattleUI"></param>
    public void hideCard()
    {
        model.contentComp.cardComp.visible = false;
        
        // 继续战斗
        continueBattle();
        
        // 显示战斗UI
        selectCardBattleUI(true);
    }

    /// <summary>
    /// 查看战斗信息打开显示卡牌
    /// </summary>
    public void viewInfoShowCard()
    {
        model.contentComp.cardComp.visible = true;
    }
    
    /// <summary>
    /// 查看战斗信息隐藏卡牌
    /// </summary>
    public void viewInfoHideCard()
    {
        model.contentComp.cardComp.visible = false;
    }
}