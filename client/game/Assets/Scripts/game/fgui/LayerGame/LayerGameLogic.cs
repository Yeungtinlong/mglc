using FairyGUI;
using ShineEngine;


public partial class LayerGameData : IShowData
{
}
public partial class LayerGameLogic : BaseLogic
{
    public static LayerGameLogic logic;
    
    public override void onShow()
    {
        logic = this;
        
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

    public void hideBg()
    {
        model.bgGra.visible = false;
    }

    public void showBg()
    {
        model.bgGra.visible = true;
    }
    
    /// <summary>
    /// 战斗开始
    /// </summary>
    public void battleStart()
    {
        LayerMainLogic.logic.model.visible = false;
        UINavigationLogic.logic.hideNav();
    }

    /// <summary>
    /// 战斗退出
    /// </summary>
    public void battleExit()
    {
        LayerMainLogic.logic.model.visible = true;
        UINavigationLogic.logic.showNav();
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