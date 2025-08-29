/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemResBtnLogic : ItemLogic
{
    private int resId;
    private int count;
    
    public override void onShow()
    {
        // Ctrl.log("[ItemResBtn] model 显示完成 ...");
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.onClick.Set(() =>
        {
            BoardBagResDetailLogic.show(new BoardBagResDetailData()
            {
                resData = new ResData()
                {
                    resID = resId,
                    count = count,
                }
            });
        });
    }

    public void setInfo(int resId,int count)
    {
        this.resId = resId;
        this.count = count;
        model.icon = GResConfig.getG(resId).icon;
    }
}