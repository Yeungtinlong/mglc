public partial class BoardBattleOverData : IShowData
{
}
public partial class BoardBattleOverLogic : BaseLogic
{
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
        model.titleLb.text = GLanguageConfig.getText("shangxianshibai");
        model.monsterComp.numLb.text = DYBattleData.shareData().maxMonsterNum + "/" + 
            DYBattleData.shareData().maxMonsterNum;
    }

    public override void onDispose()
    {
        base.onDispose();

        if (DYBattleData.shareData().reliveCount >= GConstant.ResurrectNum)
        {
            BoardBattleFailLogic.show();    
        }
        else
        {
            BoardBattleReliveLogic.show();
        }
    }
}