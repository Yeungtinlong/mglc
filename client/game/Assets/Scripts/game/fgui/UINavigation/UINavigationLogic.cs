using System;
using System.Collections.Generic;

public partial class UINavigationData : IShowData
{
}
public partial class UINavigationLogic : BaseLogic
{
    public static UINavigationLogic logic
    {
        get;
        set;
    }

    // 导航按钮
    public readonly List<ItemNavigation> navBtns = new List<ItemNavigation>();

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        navBtns.Add(model.navComp.shopBtn);
        navBtns.Add(model.navComp.turretBtn);
        navBtns.Add(model.navComp.battleBtn);
        navBtns.Add(model.navComp.trainBtn);
        navBtns.Add(model.navComp.heorBtn);
        

        // 导航变化事件
        model.navComp.navigationController.onChanged.Set(() =>
        {
            var selectIndex = model.navComp.navigationController.selectedIndex;
            UserSystemUtils.navSelectIndex = selectIndex;
            UserSystemUtils.preNavSelectIndex = model.navComp.navigationController.previsousIndex;
            onChangeNav();
        });
        
        // 默认选中战斗
        model.navComp.navigationController.selectedIndex = EnumNavType.battle;
    }

    public override void onShow()
    {
        base.onShow();
        logic = this;
        config.isCenter = true;
        config.isNotFullScreen = false;
        
        // 初始化按钮名称
        initTitleName();
        
        // 初始化红点
        initRed();
    }

    /// <summary>
    /// 初始化按钮名称
    /// </summary>
    public void initTitleName()
    {
        model.navComp.shopBtn.title = GLanguageConfig.getText("shop");
        model.navComp.turretBtn.title = GLanguageConfig.getText("turret");
        model.navComp.battleBtn.title = GLanguageConfig.getText("battle");
        model.navComp.trainBtn.title = GLanguageConfig.getText("train");
        model.navComp.heorBtn.title = GLanguageConfig.getText("hero");
    }
    
    /// <summary>
    /// 初始化红点
    /// </summary>
    public void initRed()
    {
        model.navComp.shopBtn.redPointComp.logic.initRed(GRedPointType.MainShop);
        model.navComp.turretBtn.redPointComp.logic.initRed(GRedPointType.MainTurret);
        model.navComp.battleBtn.redPointComp.logic.initRed(GRedPointType.MainBattle);
        model.navComp.trainBtn.redPointComp.logic.initRed(GRedPointType.MainTrain);
        model.navComp.heorBtn.redPointComp.logic.initRed(GRedPointType.MainHero);
    }

    /// <summary>
    /// 切换导航
    /// </summary>
    /// <param name="index"></param>
    /// <param name="act"></param>
    public void changeNav(int index, Action act)
    {
        model.navComp.navigationController.selectedIndex = index;
        addTimeOutFunc(act,100);
    }
    
    /// <summary>
    /// 隐藏导航
    /// </summary>
    public void hideNav()
    {
        model.visible = false;
    }

    /// <summary>
    /// 显示导航
    /// </summary>
    public void showNav()
    {
        model.visible = true;
    }
}