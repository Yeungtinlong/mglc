using System.Collections.Generic;
using ShineEngine;

public partial class ItemIdlePlaceNavLogic : ItemLogic
{
    // 地点Id
    public int placeId;

    // 显示的按钮(必须是3个元素)
    public List<ItemIdlePlaceBtn> showBtnList = new ();

    // 临时移动
    public ItemIdlePlaceBtn tmpMoveBtn;
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        showBtnList.Add(model.place1Btn);
        showBtnList.Add(model.place2Btn);
        showBtnList.Add(model.place3Btn);

        tmpMoveBtn = model.place4Btn;
        
        // 初始按钮位置
        initBtnPos();
        
        // 按钮点击
        model.place1Btn.onClick.Set(() => { onBtnClick(model.place1Btn);});
        model.place2Btn.onClick.Set(() => { onBtnClick(model.place2Btn);});
        model.place3Btn.onClick.Set(() => { onBtnClick(model.place3Btn);});
        model.place4Btn.onClick.Set(() => { onBtnClick(model.place4Btn);});

        placeId = AdventureSystemUtils.getAdvPalceId();
        
        addIntervalFunc((dt) => {moveUpdate();});
    }

    /// <summary>
    /// 点击按钮
    /// </summary>
    /// <param name="placeBtn"></param>
    public void onBtnClick(ItemIdlePlaceBtn placeBtn)
    {
        MainC.audio.playSound(AudioUtils.uiClickSound);
        
        if (isMoving()) return;
        
        var tmpData = GAdventurePlaceConfigEx.placePrevNextDict[placeId];
        int prevPlaceId = tmpData.Key;
        int nextPlaceId = tmpData.Value;
        if (prevPlaceId == 0 && nextPlaceId == 0) return;

        if (isLeftBtn(placeBtn))
        {
            if (prevPlaceId == 0) return;
            
            var tmpPrevData = GAdventurePlaceConfigEx.placePrevNextDict[prevPlaceId];
            var tmpPrevPlaceId = tmpPrevData.Key;
            refreshMovePlaceBtn(tmpPrevPlaceId);
            tmpMoveBtn.visible = tmpPrevPlaceId > 0;
            tmpMoveBtn.stateController.selectedIndex = tmpPrevPlaceId == AdventureSystemUtils.getAdvPalceId() ? 1 : 0;
            hideArrowImg();
            startMove(() =>
            {
                showArrowImg();
                refreshPlaceBtn();
                refreshResUI();
                tmpMoveBtn.stateController.selectedIndex = 0;
            }, true);
            placeId = prevPlaceId;
            var tmpRightBtn = getRightBtn();
            showBtnList.Insert(0, tmpMoveBtn);
            tmpMoveBtn = tmpRightBtn;
            showBtnList.RemoveAt(showBtnList.Count - 1);
        }
        else if (isRightBtn(placeBtn))
        {
            if (nextPlaceId == 0) return;
            
            var tmpNextData = GAdventurePlaceConfigEx.placePrevNextDict[nextPlaceId];
            var tmpNextPlaceId = tmpNextData.Value;
            refreshMovePlaceBtn(tmpNextPlaceId);
            tmpMoveBtn.visible = tmpNextPlaceId > 0;
            tmpMoveBtn.stateController.selectedIndex = tmpNextPlaceId == AdventureSystemUtils.getAdvPalceId() ? 1 : 0;
            hideArrowImg();
            startMove(() =>
            {
                showArrowImg();
                refreshPlaceBtn();
                refreshResUI();
                tmpMoveBtn.stateController.selectedIndex = 0;
            }, false);
            placeId = nextPlaceId;
            showBtnList.Add(tmpMoveBtn);
            tmpMoveBtn = getLeftBtn();
            showBtnList.RemoveAt(0);
        }
    }
    
    /// <summary>
    /// 是否左边按钮
    /// </summary>
    /// <param name="placeBtn"></param>
    /// <returns></returns>
    public bool isLeftBtn(ItemIdlePlaceBtn placeBtn)
    {
        return showBtnList.IndexOf(placeBtn) == 0;
    }

    /// <summary>
    /// 是否右边按钮
    /// </summary>
    /// <param name="placeBtn"></param>
    /// <returns></returns>
    public bool isRightBtn(ItemIdlePlaceBtn placeBtn)
    {
        return showBtnList.IndexOf(placeBtn) == 2;
    }

    /// <summary>
    /// 左侧按钮
    /// </summary>
    /// <returns></returns>
    public ItemIdlePlaceBtn getLeftBtn()
    {
        return showBtnList[0];
    }
    
    /// <summary>
    /// 中间按钮
    /// </summary>
    /// <returns></returns>
    public ItemIdlePlaceBtn getMidBtn()
    {
        return showBtnList[1];
    }
    
    /// <summary>
    /// 右侧按钮
    /// </summary>
    /// <returns></returns>
    public ItemIdlePlaceBtn getRightBtn()
    {
        return showBtnList[2];
    }

    /// <summary>
    /// 临时移动按钮
    /// </summary>
    /// <returns></returns>
    public ItemIdlePlaceBtn getTmpMoveBtn()
    {
        return tmpMoveBtn;
    }
    
    public override void onRefreshData()
    {
        base.onRefreshData();
        
        // 刷新地点按钮
        refreshPlaceBtn();

        // 刷新资源
        refreshResUI();
    }
    
    /// <summary>
    /// 刷新地点按钮
    /// </summary>
    /// <param name="placeConfig"></param>
    public void refreshPlaceBtn()
    {
        var tmpData = GAdventurePlaceConfigEx.placePrevNextDict[placeId];
        int prevPlaceId = tmpData.Key;
        int nextPlaceId = tmpData.Value;
        if (prevPlaceId == 0 && nextPlaceId == 0) return;

        var leftBtn = getLeftBtn();
        var midBtn = getMidBtn();
        var rightBtn = getRightBtn();
        midBtn.visible = true;
        leftBtn.visible = prevPlaceId > 0;
        model.prevArrowImg.visible = leftBtn.visible;
        rightBtn.visible = nextPlaceId > 0;
        model.nextArrowImg.visible = rightBtn.visible;
        
        leftBtn.logic.placeId = prevPlaceId;
        midBtn.logic.placeId = placeId;
        rightBtn.logic.placeId = nextPlaceId;
        
        if (prevPlaceId > 0)
        {
            leftBtn.placeLb.text = "关卡" + AdventureSystemUtils.getPlaceStr(prevPlaceId);
        }
        midBtn.placeLb.text = "关卡" + AdventureSystemUtils.getPlaceStr(placeId);
        if (nextPlaceId > 0)
        {
            rightBtn.placeLb.text = "关卡" + AdventureSystemUtils.getPlaceStr(nextPlaceId);
        }

        var tmpPlaceId = AdventureSystemUtils.getAdvPalceId();
        leftBtn.stateController.selectedIndex = prevPlaceId == tmpPlaceId ? 1 : 0;
        midBtn.stateController.selectedIndex = placeId == tmpPlaceId ? 1 : 0;
        rightBtn.stateController.selectedIndex = nextPlaceId == tmpPlaceId ? 1 : 0;
    }
    
    /// <summary>
    /// 刷新资源
    /// </summary>
    public void refreshResUI()
    {
        var placeConfig = GAdventurePlaceConfig.getG(placeId);
        model.resList.itemRenderer = (index, item) =>
        {
            var itemRes = item as ItemIdleResSpeed;
            itemRes.resComp.icon = GResConfig.getG(placeConfig.idleReward[index][1]).icon;
            itemRes.speedLb.text = "+" + placeConfig.idleReward[index][2].ToString() + "/时";
            itemRes.resComp.logic.setInfo(placeConfig.idleReward[index][1], -1);
        };
        model.resList.numItems = placeConfig.idleReward.Length;
    }

    /// <summary>
    /// 刷新移动按钮内容
    /// </summary>
    /// <param name="placeId"></param>
    public void refreshMovePlaceBtn(int placeId)
    {
        if (placeId == 0) return;
        
        tmpMoveBtn.visible = true;
        tmpMoveBtn.placeLb.text = "关卡" + AdventureSystemUtils.getPlaceStr(placeId);
    }

    /// <summary>
    /// 隐藏箭头
    /// </summary>
    public void hideArrowImg()
    {
        Tween.normal.create(1, 0, 300, alpha =>
        {
            model.prevArrowImg.alpha = alpha;
            model.nextArrowImg.alpha = alpha;
        }, () => { });
    }

    /// <summary>
    /// 显示箭头
    /// </summary>
    public void showArrowImg()
    {
        Tween.normal.create(0, 1, 300, alpha =>
        {
            model.prevArrowImg.alpha = alpha;
            model.nextArrowImg.alpha = alpha;
        }, () => { });
    }
}