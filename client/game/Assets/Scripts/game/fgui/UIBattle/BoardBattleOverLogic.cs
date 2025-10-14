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
        var levelConfig = GLevelConfig.getG(AdventureSystemUtils.curLevelId);
        model.titleLb.text = GLanguageConfig.getText("shangxianshibai");
        model.numLb.text = levelConfig.monstermax + "/" + levelConfig.monstermax;
    }

    public override void onDispose()
    {
        base.onDispose();
        
        // 战斗结束, 弹出结算界面
    }
}