/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class 
    ItemBagResDetailFromLogic : ItemLogic
{
    public override void onShow()
    {
        // Ctrl.log("[ItemBagResDetailFrom] model 显示完成 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.goBtn.onClick.Set(() =>
        {
            var navName = model.titleLb.text;
            if ("战斗".Equals(navName) || "挂机奖励".Equals(navName) || "章节奖励".Equals(navName))
            {
                var isUnlock = GPlayer.data.user.funcUnlockList.Contains(EnumFuncionUnlockType.battle);
                if (!isUnlock)
                {
                    EventShowTipsData.create("该功能尚未解锁").dispatch();
                    return;
                }
            }
            EventPageNavigationData.create(navName).dispatch();
            BoardBagResDetailLogic.dispose();
            BoardBagResUpDetailLogic.dispose();
        });
    }
}