/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class BoardBagResUpDetailData : IShowData
{
    public int type;
}
public partial class BoardBagResUpDetailLogic : BaseLogic
{
    public override void onShow()
    {
        // Ctrl.log("[BoardBagResUpDetail] model 显示 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.backBtn.onClick.Set(dispose);

        model.typeController.selectedIndex = showData.type;
    }
}