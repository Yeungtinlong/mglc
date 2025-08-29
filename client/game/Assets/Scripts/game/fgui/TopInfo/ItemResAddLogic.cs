/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemResAddLogic : ItemLogic
{
    private int resId;
    
    private int resCount; 

    public override void onShow()
    {
        // Ctrl.log("[ItemResAdd] model 显示完成 ...");
    }
    
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.effectObj.logic.loadEffect("effects/prefabs/ui_coin_1.prefab");
    }

    public void showInfo(int resId)
    {
        this.resId = resId;
        model.stateController.selectedIndex = 0;
        model.valueLb.text = ResSystemUtils.getResCount(resId).ToString();
    }
    
    /// <summary>
    /// 滚动更新资源
    /// </summary>
    /// <param name="resId"></param>
    public void rollUpdateRes()
    {
        if (resCount <= 0)
        {
            return;
        }
        
        var endCount = (int)ResSystemUtils.getResCount(resId);
        var startCount = Math.Max(endCount - resCount, 0);

        GTween.To(startCount, endCount, 0.8F).OnUpdate(tweener =>
        {
            model.stateController.selectedIndex = 1;
            model.valueLb.text = ((long)tweener.value.x).ToString();
        }).OnComplete(() =>
        {
            showInfo(resId);
            model.effectObj.logic.playEffect();
        });
        
        resCount = 0;
    }

    [BindSysEvent]
    private void onResUpdate(EventResUpdateData evt)
    {
        if (evt.resId == 0 || evt.resId == resId)
        {
            if (!evt.isFromPray)
            {
                showInfo(resId);
            }
            else
            {
                resCount = evt.count;
            }
        }
    }

    [BindSysEvent]
    private void onResUpdate(EventSendRewardData evt)
    {
        showInfo(resId);
    }
}