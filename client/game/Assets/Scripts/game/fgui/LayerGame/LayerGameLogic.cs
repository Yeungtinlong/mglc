using FairyGUI;
using ShineEngine;


public partial class LayerGameData : IShowData
{
}
public partial class LayerGameLogic : BaseLogic
{
    public override void onShow()
    {
        UIConfig.lockOffsetTop = true;
        UINavigationLogic.show();

        BattleManager.instance.init();
        
        UserSystemUtils.updateAchievementPro(AchievementType.login);
        
        addTimeOutFunc((() => { MainC.audio.playMusic(ConstantUtils.bgmMusic, true); }), 1000);
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        GRoot.inst.onTouchBegin.Add(() =>
        {
            if (LayerMainLogic.logic != null)
            {
                LayerMainLogic.logic.model.contentComp.rewardInfoComp.logic.hideReward();
            }
        });
        
        GRoot.inst.onClick.Add(() => {
            BattleUIManager.instance.hideTurretRange();    
            BattleUIManager.instance.uguiUITurretInfo.hideInfo();
            
            DYBattleData.shareData().isTurretInfoClick = false;
        });
    }

    /// <summary>
    /// 战斗开始
    /// </summary>
    public void battleStart()
    {
        model.bgGra.visible = false;
        LayerMainLogic.logic.model.visible = false;
        UINavigationLogic.logic.hideNav();
    }

    /// <summary>
    /// 战斗退出
    /// </summary>
    public void battleExit()
    {
        model.bgGra.visible = true;
        LayerMainLogic.logic.model.visible = true;
        UINavigationLogic.logic.showNav();
    }
    
    /// <summary>
    /// 关卡模式战斗开始
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onLevelBattleStart(EventBattleLevelStartData evt)
    {
        battleStart();
    }
    
    /// <summary>
    /// 关卡模式战斗退出
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onLevelBattleExit(EventBattleLevelExitData evt)
    {
        battleExit();
    }

    /// <summary>
    /// 资源变化
    /// </summary>
    /// <param name="evt"></param>
    [BindSysEvent]
    public void onUpdateRes(EventResUpdateData evt)
    {
        if (evt.resId == EnumResType.adTicket)
        {
            DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
            {
                type = UI2SceneType.refreshRes,
            });
        }
    }
}