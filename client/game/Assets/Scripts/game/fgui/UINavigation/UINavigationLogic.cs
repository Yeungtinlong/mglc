using System.Collections.Generic;

public partial class UINavigationData : IShowData
{

}
public partial class UINavigationLogic : BaseLogic
{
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
            onChangeNav();
        });
        
        // 默认选中战斗
        model.navComp.navigationController.selectedIndex = EnumNavType.battle;
    }

    public override void onShow()
    {
        base.onShow();
        config.isCenter = true;
        config.isNotFullScreen = false;
    }
    
    // 初始化红点
    public void initRed()
    {
        
    }
}