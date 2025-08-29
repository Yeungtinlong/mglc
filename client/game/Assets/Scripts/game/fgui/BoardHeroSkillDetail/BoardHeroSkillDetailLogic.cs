/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardHeroSkillDetailData : IShowData
{
    public int skillId;
}
public partial class BoardHeroSkillDetailLogic : BaseLogic
{
    public override void onShow()
    {
        // Ctrl.log("[BoardHeroSkillDetail] model 显示 ...");
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        refreshUI();
    }

    public void refreshUI()
    {
        model.skillDetailView.logic.refreshUI(showData.skillId);
    }
}