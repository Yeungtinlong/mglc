using ShineEngine;

public partial class LayerShopData : IShowData
{
}
public partial class LayerShopLogic : BaseLogic
{
    private static LayerShopLogic _logic;
    public static LayerShopLogic logic => _logic;

    // 剩余时间
    public long leftTime;
    
    public override void onShow()
    {
        base.onShow();
        _logic = this;
        
        model.dayRewardTitleLb.text = GLanguageConfig.getText("meirilingqu");
        model.dayRewardBtn.text = GLanguageConfig.getText("meirilingqu");
        
        addIntervalFunc(refreshLeftTime, 200);

        model.diamondComp.addBtn.visible = false;
        model.goldComp.addBtn.visible = false;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 每日领取
        model.dayRewardBtn.onClick.Set(() =>
        {
            var shopEvt = EventShopBuyData.create();
            shopEvt.type = 2;
            shopEvt.dispatch(() =>
            {
                if (shopEvt.code == ErrorCode.ERROR_CODE_OK)
                {
                    refreshDayRewardUI(); 
                    if (shopEvt.rewardList.Count > 0)
                    {
                        BoardRewardGetLogic.show(new BoardRewardGetData()
                        {
                            rewardList = shopEvt.rewardList,
                        });
                    }
                }
                else
                {
                    TopTextInfoLogic.show(shopEvt.message);
                }
            });
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        
        refreshUI();
    }
    
    /// <summary>
    /// 刷新UI
    /// </summary>
    public void refreshUI()
    {
        model.gTop.visible = false;
        
        setLeftTime();
        
        refreshLeftTime(0);
        
        refreshDayRewardUI();

        refreshShopUI();
        
        refreshResUI();
        
        addTimeOutFunc(() =>
        {
            model.contentAni.Play();
        }, 50);
    }

    /// <summary>
    /// 设置倒计时
    /// </summary>
    public void setLeftTime()
    {
        var curTime = UserSystemUtils.getCurTimeMs();
        leftTime = TimeUtils.getNextDailyTime(curTime) - curTime;   
    }

    /// <summary>
    /// 刷新倒计时
    /// </summary>
    /// <param name="dt"></param>
    public void refreshLeftTime(int dt)
    {
         leftTime -= dt;

         if (leftTime <= 0)
         {
             setLeftTime();
         }

         model.timeLb.text = GLanguageConfig.getText("meirilingqu1");
         model.timeLb.setTextParams(stringTools.timeFormat5(leftTime / 1000));
    }
    
    /// <summary>
    /// 刷新每日奖励
    /// </summary>
    public void refreshDayRewardUI()
    {
        var shopConfigList = GShopConfigEx.shopTypeMap[3];

        model.dayRewardShopList.itemRenderer = (index, item) =>
        {
            var shopConfig = shopConfigList[index];
            var rewardConfig = GRewardConfig.getG(UserSystemUtils.getDayRewardId());
            var itemReward = item as ItemShopDayReward;
            itemReward.iconLoader.url = shopConfig.icon;

            var resId = 0;
            if (index <= 0)
            {
                resId = rewardConfig.packShow[0][0];
                itemReward.numLb.text = rewardConfig.packShow[0][1].ToString();    
            }
            else if (index <= 1)
            {
                resId = rewardConfig.packShow[1][0];
                itemReward.numLb.text = rewardConfig.packShow[1][1].ToString();
            }
            else if (index <= 2)
            {
                resId = rewardConfig.packShow[2][0];
                itemReward.numLb.text = rewardConfig.packShow[2][1].ToString();
            }

            if (resId > 0)
            {
                itemReward.onClick.Set(() =>
                {
                    BoardResDetailLogic.show(new BoardResDetailData()
                    {
                        resId = resId
                    });
                });
            }
        };
        model.dayRewardShopList.numItems = shopConfigList.Count;

        if (UserSystemUtils.isShopDayRewardCanReceive())
        {
            model.dayRewardBtn.enabled = true;
            model.dayRewardBtn.titleLb.text = GLanguageConfig.getText("meirilingqu");
        }
        else
        {
            model.dayRewardBtn.enabled = false;
            model.dayRewardBtn.titleLb.text = GLanguageConfig.getText("yilingqu");
        }
    }

    /// <summary>
    /// 刷新商品列表
    /// </summary>
    public void refreshShopUI()
    {
        var shopConfigList = GShopConfigEx.shopTypeMap[2];

        model.shopList.itemRenderer = (index, item) =>
        {
            var itemShop = item as ItemShopReward;
            var shopConfig = shopConfigList[index];
            var shopItemData = UserSystemUtils.getShopItemData(shopConfig.id);
            var rewardConfig = GRewardConfig.getG(shopConfig.reward);
            itemShop.nameLb.text = GLanguageConfig.getText(shopConfig.name);
            itemShop.iconLoader.url = shopConfig.icon;
            itemShop.numLb.text = rewardConfig.packShow[0][1].ToString();
            
            var selectIndex = 3;
            if (shopConfig.share == 1)
            {
                if (shopItemData.buyCount < shopConfig.share)
                {
                    selectIndex = 2;
                    itemShop.shareBuyBtn.priceLb.text = GLanguageConfig.getText("mianfei");
                }
                else if (shopItemData.buyCount < shopConfig.maxCount)
                {
                    var leftCount = shopConfig.maxCount - shopItemData.buyCount;
                    itemShop.adBuyBtn.priceLb.text = leftCount <= 1 ? GLanguageConfig.getText("mianfei") : 
                        GLanguageConfig.getText("mianfei") + $"({leftCount})";
                    selectIndex = 1;
                    itemShop.adBuyBtn.gMid.EnsureBoundsCorrect();
                }
            }
            else if (shopItemData.buyCount < shopConfig.maxCount)
            {
                var leftCount = shopConfig.maxCount - shopItemData.buyCount;
                selectIndex = 0;
                itemShop.diamondBuyBtn.iconLoader.url = GItemConfig.getG(EnumResType.diamond).icon1;
                itemShop.diamondBuyBtn.priceLb.text = leftCount == 1 ? shopConfig.price + "" : 
                    shopConfig.price + $"({leftCount})";
                itemShop.diamondBuyBtn.gMid.EnsureBoundsCorrect();
            }
            itemShop.btnController.selectedIndex = selectIndex;
            itemShop.buyOverBtn.text = GLanguageConfig.getText("yishouqing");
            itemShop.gDiscount.visible = !string.IsNullOrEmpty(shopConfig.discount);
            if (itemShop.gDiscount.visible)
            {
                itemShop.disacountLb.text = GLanguageConfig.getText(shopConfig.discount);
            }
            
            // 钻石
            itemShop.diamondBuyBtn.onClick.Set(() => { 
                shopBuy(shopConfig);
            });
            
            // 广告
            itemShop.adBuyBtn.onClick.Set(() => { 
                shopBuy(shopConfig);
            });
            
            // 广告
            itemShop.shareBuyBtn.onClick.Set(() => { 
                shopBuy(shopConfig);
            });
            
            itemShop.iconLoader.onClick.Set(() => { 
                BoardResDetailLogic.show(new BoardResDetailData()
                {
                    resId = rewardConfig.packShow[0][0]
                });
            });
        };
        model.shopList.numItems = shopConfigList.Count;
    }

    /// <summary>
    /// 购买商品
    /// </summary>
    /// <param name="shopConfig"></param>
    public void shopBuy(GShopConfig shopConfig)
    {
        var shopEvt = EventShopBuyData.create();
        shopEvt.type = 1;
        shopEvt.id = shopConfig.id;
        shopEvt.dispatch(() =>
        {
            if (shopEvt.code == ErrorCode.ERROR_CODE_OK)
            {
                refreshShopUI();
                if (shopEvt.rewardList.Count > 0)
                {
                    BoardRewardGetLogic.show(new BoardRewardGetData()
                    {
                        rewardList = shopEvt.rewardList,
                    });
                }
            }
            else
            {
                TopTextInfoLogic.show(shopEvt.message);
            }
        });
    }
    
    /// <summary>
    /// 刷新资源
    /// </summary>
    public void refreshResUI()
    {
        refreshDiamondResUI();
        refreshGoldResUI();
        refreshAdTicketResUI();
    }
    
    /// <summary>
    /// 刷新钻石
    /// </summary>
    public void refreshDiamondResUI()
    {
        model.diamondComp.resComp.iconLoader.url = GItemConfig.getG(EnumResType.diamond).icon;
        model.diamondComp.resComp.numLb.text = ResSystemUtils.getResCount(EnumResType.diamond).ToString();
    }
    
    /// <summary>
    /// 刷新金币
    /// </summary>
    public void refreshGoldResUI()
    {
        model.goldComp.resComp.iconLoader.url = GItemConfig.getG(EnumResType.gold).icon;
        model.goldComp.resComp.numLb.text = ResSystemUtils.getResCount(EnumResType.gold).ToString();
    }
    
    /// <summary>
    /// 刷新免广告券
    /// </summary>
    public void refreshAdTicketResUI()
    {
        model.adComp.iconLoader.url = GItemConfig.getG(EnumResType.adTicket).icon;
        model.adComp.numLb.text = ResSystemUtils.getResCount(EnumResType.adTicket).ToString();
    }
    
    /// <summary>
    /// 资源更新
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onResUpdate(EventResUpdateData evt)
    {
        if (evt.resId == EnumResType.gold)
        {
            refreshGoldResUI();
        }
        else if (evt.resId == EnumResType.diamond)
        {
            refreshDiamondResUI();
        }
        else if (evt.resId == EnumResType.adTicket)
        {
            refreshAdTicketResUI();
        }
    }
}