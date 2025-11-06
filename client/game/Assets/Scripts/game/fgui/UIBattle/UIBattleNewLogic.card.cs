public partial class UIBattleNewData : IShowData
{

}
public partial class UIBattleNewLogic : BaseLogic
{
    public void onSelectCardShow()
    {
        model.cardComp.visible = false;

        model.cardComp.titleLb.text = GLanguageConfig.getText("xuanzexinliliang");
        model.cardComp.refreshBtn.text = GLanguageConfig.getText("huanyipi");
        model.cardComp.adRefreshBtn.text = GLanguageConfig.getText("huanyipi");
        model.cardComp.adHighRefreshBtn.text = GLanguageConfig.getText("huanyipi");
        model.cardComp.leftDescLb.text = GLanguageConfig.getText("benguanshengyucishu");
        
        // 查看战斗信息
        model.cardComp.viewBtn.text = ConstantUtils.viewBattleInfoTxt;
    }

    public void onSelectCardBindUIEvent()
    {
        // 换一个
        model.cardComp.refreshBtn.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.isHighRefresh = false;
            EventCardRefreshData.create().dispatch();
        });
        
        // 广告换一个
        model.cardComp.adRefreshBtn.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.isHighRefresh = false; 
            EventCardRefreshData.create().dispatch();
        });
        
        // 广告高级换一个
        model.cardComp.adHighRefreshBtn.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.isHighRefresh = true;
            EventCardRefreshData.create().dispatch();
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
            selectCardUse(model.cardComp.card1Comp);
        });
        
        // 卡牌2
        model.cardComp.card2Comp.onClick.Set(() =>
        {
            selectCardUse(model.cardComp.card2Comp);
        });
        
        // 卡牌3
        model.cardComp.card3Comp.onClick.Set(() =>
        {
            selectCardUse(model.cardComp.card3Comp);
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

        refreshRefreshBtn();
        
        // 刷新资源
        refreshRes();
    }

    /// <summary>
    /// 刷新资源
    /// </summary>
    public void refreshRes()
    {
        // 灵魂球
        model.cardComp.soulComp.numLb.text = DYBattleData.shareData().soulBallNum.ToString();
        
        // 免广告圈
        model.cardComp.adComp.icon = GItemConfig.getG(EnumResType.adTicket).icon1;
        model.cardComp.adComp.numLb.text = ResSystemUtils.getResCount(EnumResType.adTicket).ToString();
    }
    
    /// <summary>
    /// 刷新按钮
    /// </summary>
    public void refreshRefreshBtn()
    {
        var selectIndex = 0;
        var cardData = DYBattleData.shareData().cardData;
        
        // 前4次不显示
        if (cardData.cardCount <= GConstant.TurretRefresh)
        {
            if (cardData.isRefresh)
            {
                selectIndex = 1;
            }
            else
            {
                selectIndex = cardData.refreshCount >= GConstant.RespawnLowNum ? 2 : 0;
            }
        }
        else
        {
            var isHaveHighCard = AdventureSystemUtils.isHaveHighCard();
            var isShowHighRefresh = AdventureSystemUtils.isCardShowHighRefresh();
            if (cardData.isRefresh) // 刷新后
            {
                selectIndex = isShowHighRefresh && !isHaveHighCard ? 7 : 8;
            }
            else // 刷新前
            {
                if (cardData.refreshCount < GConstant.RespawnLowNum)
                {
                    selectIndex = isShowHighRefresh && !isHaveHighCard ? 3 : 5;
                }
                else
                {
                    selectIndex = isShowHighRefresh && !isHaveHighCard ? 4 : 6;
                }
            }
        }
        model.cardComp.refreshController.selectedIndex = selectIndex;

        var leftCount = GConstant.RespawnLowNum - DYBattleData.shareData().cardData.refreshCount;
        leftCount = leftCount < 0 ? 0 : leftCount;
        model.cardComp.leftDescLb.setTextParams(leftCount + "/" + GConstant.RespawnLowNum);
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
        var cardData = DYBattleData.shareData().cardData;
        var cardId = cardData.canSelectCardIdList[index];
        var cardConfig = GCardConfig.getG(cardId);
        var turretConfig = GTurretConfig.getG(cardConfig.turret);
        var modelConfig = GModelConfig.getG(turretConfig.model);
        var soulNum = DYBattleData.shareData().soulBallNum;

        itemCard.resController.selectedIndex = soulNum < cardConfig.price ? 0 : 1;
        itemCard.qualityController.selectedIndex = cardConfig.high;
        itemCard.stateController.selectedIndex = cardConfig.build == 1 ? 0 : 1;
        
        itemCard.titleLb.text = GLanguageConfig.getText(cardConfig.name);
        itemCard.descLb.text = GLanguageConfig.getText(cardConfig.desc);
        itemCard.iconLoader.url = modelConfig.icon1;

        itemCard.logic.cardId = cardId;

        // 价格
        var price = cardConfig.price;
        if (cardData.isHighRefresh && cardConfig.high == 1)
        {
            price = 0;
        }
        if (price == 0)
        {
            itemCard.soulNumLb.text = GLanguageConfig.getText("mianfei");
        }
        else
        {
            itemCard.soulNumLb.text = price.ToString();
        }
    }

    /// <summary>
    /// 卡牌选择
    /// </summary>
    public void selectCardUse(ItemSelectCard itemCard)
    {
        var cardId = itemCard.logic.cardId;
        var cardConfig = GCardConfig.getG(cardId);
        var price = cardConfig.price;
        if (DYBattleData.shareData().cardData.isHighRefresh && cardConfig.high == 1)
        {
            price = 0;
        }

        if (DYBattleData.shareData().soulBallNum < price && false)
        {
            TopTextInfoLogic.show(ConstantUtils.soulNumNotEnoughTxt);
            return;
        }
        
        var cardEvt = EventSelectCardData.create();
        cardEvt.cardId = cardId;
        cardEvt.dispatch(() =>
        {
            model.cardComp.visible = false;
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