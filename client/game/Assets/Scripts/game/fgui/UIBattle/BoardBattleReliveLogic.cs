using System;

public partial class BoardBattleReliveData : IShowData
{

}
public partial class BoardBattleReliveLogic : BaseLogic
{
    public override void onShow()
    {
        model.titleLb.text = GLanguageConfig.getText("fuhuo");
        model.msDescLb.text = GLanguageConfig.getText("fuhuowenan1");
        model.reliveBtn.titleLb.text = GLanguageConfig.getText("fuhuo");

        config.isNotFullScreen = false;
        config.isCenter = true;
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 复活
        model.reliveBtn.onClick.Set(() => { 
            DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
            {
                type = UI2BattleType.alterHelperState,
                helperState = EnumSysBattleState.relive,
            });
            dispose();
        });
        
        // 不用了，谢谢
        model.thxBtn.onClick.Set(() =>
        {
            BoardBattleFailLogic.show();
            dispose();
        });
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
        // 时间
        var travelTime = DYBattleData.shareData().trainTravelTime;
        var totalTravelTime = DYBattleData.shareData().totalTrainTravelTime;
        var leftTime = Math.Ceiling(totalTravelTime - travelTime);
        model.timeLb.text = GLanguageConfig.getText("fuhuowenan");
        model.timeLb.setTextParams(leftTime.ToString());
        
        // 进度条
        model.proImg.fillAmount = travelTime / totalTravelTime;
        model.pro2Img.width = model.proImg.fillAmount * model.proImg.width * model.proImg.scaleX;
        
        model.ztsgDescLb.text = GLanguageConfig.getText("fuhuowenan2");
        model.ztsgDescLb.setTextParams(GConstant.ResurrectTime.ToString());
        
        // 剩余次数
        model.leftDescLb.text = GLanguageConfig.getText("shengyucishu");
        var leftCount = GConstant.ResurrectNum - DYBattleData.shareData().reliveCount;
        if (leftCount < 0)
        {
            leftCount = 0;
        }
        model.leftDescLb.setTextParams(leftCount + "/" + GConstant.ResurrectNum);
    }
}