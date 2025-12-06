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
        model.cardComp.refreshBtn.leftDescLb.text = GLanguageConfig.getText("benguanshengyucishu");
        model.cardComp.adRefreshBtn.text = GLanguageConfig.getText("huanyipi");
        model.cardComp.adRefreshBtn.descLb.text = GLanguageConfig.getText("genggaochugjnl");
        model.cardComp.adRefreshBtn.leftDescLb.text = GLanguageConfig.getText("shengyucishu");
        model.cardComp.adAllBtn.text = GLanguageConfig.getText("woquanyao");
        model.cardComp.adAllBtn.leftDescLb.text = GLanguageConfig.getText("shengyucishu");
        
        // 查看战斗信息
        model.cardComp.viewBtn.text = ConstantUtils.viewBattleInfoTxt;
    }

    public void onSelectCardBindUIEvent()
    {
        // 换一个
        model.cardComp.refreshBtn.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.isAdRefresh = false;
            EventCardRefreshData.create().dispatch();
        });
        
        // 广告换一个
        model.cardComp.adRefreshBtn.onClick.Set(() =>
        {
            DYBattleData.shareData().cardData.isAdRefresh = true;
            EventCardRefreshData.create().dispatch();
        });
        
        // 我全要
        model.cardComp.adAllBtn.onClick.Set(() =>
        {
            selectCardUse();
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
        showMask();
        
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
    }
    
    /// <summary>
    /// 刷新按钮
    /// </summary>
    public void refreshRefreshBtn()
    {
        var selectIndex = 0;
        var cardData = DYBattleData.shareData().cardData;
        
        // 前4次不显示
        if (cardData.cardCount < GConstant.TurretRefresh)
        {
            if (cardData.isRefresh)
            {
                selectIndex = 1;
            }
            else
            {
                var freeLeftCount = GConstant.RespawnLowNum - cardData.refreshCount;
                if (freeLeftCount > 0)
                {
                    selectIndex = 0;
                }
                else
                {
                    var adLeftCount = GConstant.RespawnLowNum + GConstant.AdRefresh - cardData.refreshCount;
                    if (adLeftCount > 0)
                    {
                        selectIndex = 2;
                    }
                    else
                    {
                        selectIndex = 1;
                    }
                }
            }
        }
        else
        {
            if (cardData.isRefresh)
            {
                var allLeftCount = GConstant.CardAllMax - cardData.allCount;
                selectIndex = allLeftCount > 0 ? 7 : 8;
            }
            else
            {
                // 免费
                var freeLeftCount = GConstant.RespawnLowNum - cardData.refreshCount;
                if (freeLeftCount > 0)
                {
                    selectIndex = 3;
                    var allLeftCount = GConstant.CardAllMax - cardData.allCount;
                    if (allLeftCount <= 0)
                    {
                        selectIndex = 4;
                    }
                }
                else
                {
                    var adLeftCount = GConstant.RespawnLowNum + GConstant.AdRefresh - cardData.refreshCount;
                    var allLeftCount = GConstant.CardAllMax - cardData.allCount;
                    if (adLeftCount > 0)
                    {
                        if (allLeftCount > 0)
                        {
                            selectIndex = 5;    
                        }
                        else
                        {
                            selectIndex = 6;   
                        }
                    }
                    else
                    {
                        if (allLeftCount > 0)
                        {
                            selectIndex = 9;    
                        }
                        else
                        {
                            selectIndex = 10;   
                        } 
                    }
                }
            }
        }

        // 免费刷新
        if (selectIndex == 0 || selectIndex == 3 || selectIndex == 4)
        {
            var freeLeftCount = GConstant.RespawnLowNum - cardData.refreshCount;
            if (freeLeftCount > 0)
            {
                model.cardComp.refreshBtn.leftDescLb.setTextParams(freeLeftCount.ToString());
            }
        }
        
        // 广告刷新
        if (selectIndex == 2 || selectIndex == 5 || selectIndex == 6)
        {
            var adLeftCount = GConstant.RespawnLowNum + GConstant.AdRefresh - cardData.refreshCount;
            if (adLeftCount > 0)
            {
                model.cardComp.adRefreshBtn.leftDescLb.setTextParams(adLeftCount + "/" + GConstant.AdRefresh);
            }
        }
        
        // 我全要
        if (selectIndex == 3 || selectIndex == 5 || selectIndex == 7 || selectIndex == 9)
        {
            var allLeftCount = GConstant.CardAllMax - cardData.allCount;
            if (allLeftCount > 0)
            {
                model.cardComp.adAllBtn.leftDescLb.setTextParams(allLeftCount + "/" + GConstant.CardAllMax);
            }
        }
        
        model.cardComp.refreshController.selectedIndex = selectIndex;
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
        
        itemCard.qualityController.selectedIndex = cardConfig.quality;
        itemCard.titleLb.text = GLanguageConfig.getText(cardConfig.name);
        itemCard.descLb.text = GLanguageConfig.getText(cardConfig.desc);
        itemCard.iconLoader.url = cardConfig.icon;
        itemCard.turretIconLoader.url = modelConfig.icon;
        itemCard.logic.cardId = cardId;

        itemCard.skyTargetComp.visible = false;
        itemCard.groundTargetComp.visible = false;
        if (cardConfig.build == 1)
        {
            itemCard.skyTargetComp.descLb.text = ConstantUtils.skyTargetTxt;
            itemCard.groundTargetComp.descLb.text = ConstantUtils.groundTargetTxt;
            if (turretConfig.airground == 1)
            {
                itemCard.skyTargetComp.visible = true;
                itemCard.groundTargetComp.visible = true;
            }
            else if (turretConfig.airground == 2)
            {
                itemCard.groundTargetComp.visible = true;
            }
            else if (turretConfig.airground == 3)
            {
                itemCard.skyTargetComp.visible = true;
            }
        }

        itemCard.effectComp.visible = cardConfig.quality >= 2;
        itemCard.effectComp.logic.destoryObj();
        if (cardConfig.quality == 2)
        {
            itemCard.effectComp.logic.loadEffect(ConstantUtils.effectCardPurple, () =>
            {
                itemCard.effectComp.logic.playEffect();
            });
        }
        else if (cardConfig.quality == 3)
        {
            itemCard.effectComp.logic.loadEffect(ConstantUtils.effectCardOrange, () =>
            {
                itemCard.effectComp.logic.playEffect();
            });
        }
        else if (cardConfig.quality == 4)
        {
            itemCard.effectComp.logic.loadEffect(ConstantUtils.effectCardRed, () =>
            {
                itemCard.effectComp.logic.playEffect();
            });
        }
    }

    /// <summary>
    /// 卡牌选择
    /// </summary>
    public void selectCardUse(ItemSelectCard itemCard = null)
    {
        var cardId = 0;
        if (itemCard != null)
        {
            cardId = itemCard.logic.cardId;;
        }
        
        var cardEvt = EventSelectCardData.create();
        cardEvt.cardId = cardId;
        cardEvt.dispatch(hideSelectCard);
    }
    
    /// <summary>
    /// 隐藏卡牌界面
    /// </summary>
    /// <param name="showBattleUI"></param>
    public void hideSelectCard()
    {
        hideMask();
        model.cardComp.visible = false;
    }
}