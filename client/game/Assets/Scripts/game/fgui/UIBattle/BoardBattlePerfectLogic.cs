using ShineEngine;

public partial class BoardBattlePerfectData : IShowData
{

}
public partial class BoardBattlePerfectLogic : BaseLogic
{
    public override void onShow()
    {
        model.desc1Lb.text = ConstantUtils.perfectTxt;
        model.desc2Lb.text = ConstantUtils.killAllMonsterTxt;
    }

    public override void onRefreshData()
    {
        base.onRefreshData();
        
        refreshUI();
    }

    /// <summary>
    /// 刷新UI
    /// </summary>
    public void refreshUI()
    {
        var travelTime = DYBattleData.shareData().trainTravelTime;
        var totalTravelTime = DYBattleData.shareData().totalTrainTravelTime;
        
        var maxPro = 1F;
        if (totalTravelTime > 0)
        {
            // maxPro = travelTime / totalTravelTime;
        }
        Tween.normal.create(0F, maxPro, 500, val =>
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