/// <summary>
/// 炮台
/// </summary>
public partial class UIBattleLogic : BaseLogic
{
    /// <summary>
    /// 卡牌放置
    /// </summary>
    public void onCardPutShow()
    {
        model.cardPutComp.visible = true;
    }

    public void onCardPutBindUIEvent()
    {
        model.cardPutComp.reselectBtn.onClick.Set(() =>
        {
            model.cardPutComp.visible = false;
        });
    }
    
    public void showCardPut()
    {
    }
}