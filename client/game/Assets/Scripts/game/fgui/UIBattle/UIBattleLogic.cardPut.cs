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
        model.cardPutComp.visible = false;
    }

    public void onCardPutBindUIEvent()
    {
        model.cardPutComp.reselectBtn.onClick.Set(() =>
        {
            model.cardPutComp.visible = false;
            
            DYBattleData.shareData().ui2SceneAction.Invoke(new UI2SceneParam()
            {
                type = UI2SceneType.putPedestalOver,
            });
            
            showCard();
        });
    }
    
    public void showCardPut()
    {
        model.cardPutComp.visible = true;
    }
}