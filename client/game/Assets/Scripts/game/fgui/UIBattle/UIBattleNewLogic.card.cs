public partial class UIBattleNewData : IShowData
{

}
public partial class UIBattleNewLogic : BaseLogic
{
    public void onSelectCardShow()
    {
        model.cardComp.visible = false;

        model.cardComp.titleLb.text = GLanguageConfig.getText("xuanzexinliliang");
        model.cardComp.changeBtn.text = GLanguageConfig.getText("huanyipi");
        model.cardComp.changeAdBtn.text = GLanguageConfig.getText("huanyipi");
        model.cardComp.leftDescLb.text = GLanguageConfig.getText("benguanshengyucishu");
        
        // 查看战斗信息
        model.cardComp.viewBtn.text = ConstantUtils.viewBattleInfoTxt;
    }

    public void onSelectCardBindUIEvent()
    {
        // 换一个
        model.cardComp.changeBtn.onClick.Set(() =>
        {
            hideSelectCard();
        });
        
        // 广告换一个
        model.cardComp.changeAdBtn.onClick.Set(() =>
        {
            hideSelectCard();
        });
        
        // 查看战斗信息
        model.cardComp.viewBtn.onClick.Set(() =>
        {
            DYBattleData.shareData().ui2BattleAction.Invoke(new UI2BattleParam()
            {
                type = UI2BattleType.alterHelperState,
                helperState = EnumSysBattleState.viewBattleInfo,
            });
        });
        
        // 卡牌1
        model.cardComp.card1Comp.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.selectCardId = model.cardComp.card1Comp.logic.cardId;
            selectCardUse();
        });
        
        // 卡牌2
        model.cardComp.card2Comp.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.selectCardId = model.cardComp.card2Comp.logic.cardId;
            selectCardUse();
        });
        
        // 卡牌3
        model.cardComp.card3Comp.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.selectCardId = model.cardComp.card3Comp.logic.cardId;
            selectCardUse();
        });
    }

    /// <summary>
    /// 显示卡牌界面
    /// </summary>
    public void showSelectCard()
    {
        model.cardComp.visible = true;

        // 卡牌信息
        refreshSelectCardInfo();
    }

    /// <summary>
    /// 刷新卡牌信息
    /// </summary>
    public void refreshSelectCardInfo()
    {
        refreshSelectCardItemInfo(model.cardComp.card1Comp, 0);
        refreshSelectCardItemInfo(model.cardComp.card2Comp, 1);
        refreshSelectCardItemInfo(model.cardComp.card3Comp, 2);
    }
    
    /// <summary>
    /// 刷新单张卡牌信息
    /// </summary>
    /// <param name="itemCard"></param>
    /// <param name="index"></param>
    public void refreshSelectCardItemInfo(ItemSelectCard itemCard, int index)
    {
        var cardId = DYBattleData.shareData().cardData.canSelectCardIdList[index];
        var cardConfig = GCardConfig.getG(cardId);
        var soulNum = DYBattleData.shareData().soulBallNum;

        itemCard.resController.selectedIndex = soulNum < cardConfig.price ? 0 : 1;
        itemCard.qualityController.selectedIndex = cardConfig.high;
        itemCard.stateController.selectedIndex = cardConfig.build == 1 ? 0 : 1;
        
        itemCard.titleLb.text = GLanguageConfig.getText(cardConfig.name);
        itemCard.descLb.text = GLanguageConfig.getText(cardConfig.desc);

        itemCard.logic.cardId = cardId;
    }

    /// <summary>
    /// 卡牌选择
    /// </summary>
    public void selectCardUse()
    {
        model.cardComp.visible = false;
        
        DYBattleData.shareData().ui2BattleAction.Invoke(new UI2BattleParam()
        {
            type = UI2BattleType.alterHelperState,
            helperState = EnumSysBattleState.selectPedestal,
        });
    }
    
    /// <summary>
    /// 隐藏卡牌界面
    /// </summary>
    /// <param name="showBattleUI"></param>
    public void hideSelectCard()
    {
        model.cardComp.visible = false;
    }
}