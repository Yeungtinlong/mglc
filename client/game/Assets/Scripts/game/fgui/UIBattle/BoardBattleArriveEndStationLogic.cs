using ShineEngine;

public partial class BoardBattleArriveEndStationData : IShowData
{

}
public partial class BoardBattleArriveEndStationLogic : BaseLogic
{
    public override void onShow()
    {
        model.desc1Lb.text = ConstantUtils.arriveTxt;
        model.desc2Lb.text = ConstantUtils.monsterLeftTxt;
        model.desc2Lb.setTextParams(DYBattleData.shareData().monsterNum.ToString());
    }
    
    public override void onRefreshData()
    {
        base.onRefreshData();
        
        refreshUI();
    }

    public void refreshUI()
    {
        Tween.normal.create(0F, 1F, 500, val =>
        {
            model.proImg.width = val * model.bgImg.width;
        }, () => { }, EaseType.InQuart);
    }
    
    public override void onDispose()
    {
        base.onDispose();
        
        BoardBattleWinLogic.show();
    }
}