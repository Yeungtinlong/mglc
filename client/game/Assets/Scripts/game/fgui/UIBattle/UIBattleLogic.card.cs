/// <summary>
/// 炮台
/// </summary>
public partial class UIBattleLogic : BaseLogic
{
    public void onCardShow()
    {
        model.contentComp.cardComp.visible = false;

        model.contentComp.cardComp.titleLb.text = GLanguageConfig.getText("xuanzexinliliang");
        model.contentComp.cardComp.changeBtn.text = GLanguageConfig.getText("huanyipi");
        model.contentComp.cardComp.changeAdBtn.text = GLanguageConfig.getText("huanyipi");
        model.contentComp.cardComp.leftDescLb.text = GLanguageConfig.getText("benguanshengyucishu");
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
        
        // 卡牌1
        model.contentComp.cardComp.card1Comp.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.selectCardId = model.contentComp.cardComp.card1Comp.logic.cardId;
            cardSelect();
        });
        
        // 卡牌2
        model.contentComp.cardComp.card2Comp.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.selectCardId = model.contentComp.cardComp.card2Comp.logic.cardId;
            cardSelect();
        });
        
        // 卡牌3
        model.contentComp.cardComp.card3Comp.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.selectCardId = model.contentComp.cardComp.card3Comp.logic.cardId;
            cardSelect();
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

        // 卡牌信息
        refreshCardInfo();
    }

    /// <summary>
    /// 刷新卡牌信息
    /// </summary>
    public void refreshCardInfo()
    {
        refreshCardItemInfo(model.contentComp.cardComp.card1Comp, 0);
        refreshCardItemInfo(model.contentComp.cardComp.card2Comp, 1);
        refreshCardItemInfo(model.contentComp.cardComp.card3Comp, 2);
    }
    
    /// <summary>
    /// 刷新单张卡牌信息
    /// </summary>
    /// <param name="itemCard"></param>
    /// <param name="index"></param>
    public void refreshCardItemInfo(ItemSelectCard itemCard, int index)
    {
        var cardId = DYBattleData.shareData().cardData.canSelectCardIdList[index];
        var cardConfig = GCardConfig.getG(cardId);
        var soulNum = DYBattleData.shareData().soulBallNum;

        itemCard.resController.selectedIndex = soulNum < cardConfig.price ? 0 : 1;
        itemCard.qualityController.selectedIndex = cardConfig.high;
        itemCard.stateController.selectedIndex = cardConfig.build == 1 ? 0 : 1;
        
        itemCard.titleLb.text = GLanguageConfig.getText(cardConfig.name);
        itemCard.descLb.text = GLanguageConfig.getText(cardConfig.desc);
    }

    /// <summary>
    /// 卡牌选择
    /// </summary>
    public void cardSelect()
    {
        model.contentComp.cardComp.visible = false;
        
        DYBattleData.shareData().ui2SceneAction.Invoke(new UI2SceneParam()
        {
            type = UI2SceneType.putPedestalStart,
        });
        
        model.logic.showCardPut();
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