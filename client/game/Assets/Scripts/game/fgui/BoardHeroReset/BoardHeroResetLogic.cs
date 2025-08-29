/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardHeroResetData : IShowData
{
    public int heroId;
}
public partial class BoardHeroResetLogic : BaseLogic
{
    public override void onShow()
    {
        // Ctrl.log("[BoardHeroReset] model 显示 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.closeBtn.onClick.Set(dispose);
        
        model.navController.onChanged.Set(() =>
        {
            if (model.navController.selectedIndex == 0)
            {
                model.resetComp.logic.refreshUI(showData.heroId);
            } 
            else if (model.navController.selectedIndex == 1)
            {
                model.replaceComp.logic.refreshUI(showData.heroId);
            }
        });
        
        // 重生确认
        model.resetComp.confirmBtn.onClick.Set(() =>
        {
            EventHeroResetData.create(showData.heroId).dispatch();
        });
        
        // 替换确认
        model.replaceComp.confirmBtn.onClick.Set(() =>
        {
            var replaceHeroId = model.replaceComp.replaceHero.logic.heroId;
            if (replaceHeroId <= 0)
            {
                TopTextInfoLogic.show("请先选择要替换的英魂");
                MainC.audio.playSound(AudioUtils.uiClickSound);
                return;
            }
            EventHeroReplaceData.create(showData.heroId, replaceHeroId).dispatch();
        });
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }

    private void refreshUI()
    {
        model.resetComp.logic.refreshUI(showData.heroId);
    }
    
    
    /// <summary>
    /// 英雄重生
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onHeroReset(EventHeroResetData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            dispose();
        }
    }
    
    /// <summary>
    /// 英雄替换
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    private void onHeroReplace(EventHeroReplaceData evt)
    {
        if (evt.code == ErrorCode.ERROR_CODE_OK)
        {
            TopTextInfoLogic.show("英魂替换成功");
            dispose();
        }
    }
}