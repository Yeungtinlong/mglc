using System;
using FairyGUI;

public partial class TopPowerData : IShowData
{
    // 当前战力
    public long curPower;
    // 变化后战力
    public long afterPower;
}

public partial class TopPowerLogic : BaseLogic
{
    public static void showTopPower(TopPowerData data)
    {
        if (data.curPower == data .afterPower || data.curPower == -1) 
            return;
        show(data);
    }

    public override void onRefreshData()
    {
        base.onRefreshData();

        config.isCenter = true;
        config.isNotFullScreen = true;

        model.gInfo.visible = false;
        
        model.itemEffect.logic.loadEffect("effects/prefabs/effect_fight.prefab", () =>
        {
            model.itemEffect.logic.playEffect();
            refreshUI();
        });
    }

    /// <summary>
    /// 刷新界面
    /// </summary>
    public void refreshUI()
    {
        model.gInfo.visible = true;
        bool add = showData.curPower <= showData.afterPower;
        model.stateController.selectedIndex = add ? 0 : 1;

        model.powerLb.text = "" + showData.curPower;
        long tmpVal = showData.afterPower - showData.curPower;
        model.changeLb.text = (tmpVal < 0 ? "-" : "+") + Math.Abs(tmpVal);
        
        addTimeOutFunc(() =>
        {
            GTween.To(showData.curPower, showData.afterPower, 0.8F).OnUpdate(tweener =>
            {
                model.powerLb.text = ((long)tweener.value.x).ToString();
            }).OnComplete(() =>
            {
                model.powerLb.text = "" + showData.afterPower;
                addTimeOutFunc(dispose, 850);
            });
            
        }, 500);
        
        
        MainC.audio.playSound(AudioUtils.uiUpgradeSound);
    }
}