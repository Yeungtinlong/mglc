public partial class BoardNewMonsterData : IShowData
{
    public int monsterId;

    // 是否这战斗内
    public bool isInBattle = true;
}
public partial class BoardNewMonsterLogic : BaseLogic
{
    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 继续游戏
        model.continueBtn.onClick.Set(dispose);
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
        var monsterConfig = GMonsterConfig.getG(showData.monsterId);
        var modelConfig = GModelConfig.getG(monsterConfig.model);
        model.iconLoader.url = modelConfig.icon1;
        model.nameLb.text = GLanguageConfig.getText(monsterConfig.name);
        model.descLb.text = GLanguageConfig.getText(monsterConfig.desc);
        
        model.tagList.itemRenderer = (index, item) =>
        {
            var itemMonster = item as ItemNewMonsterDesc;
            itemMonster.descLb.text = GLanguageConfig.getText(monsterConfig.tag[index]);
        };
        model.tagList.numItems = monsterConfig.tag.Length;
        
        model.continueBtn.visible = showData.isInBattle;
    }

    public override void onDispose()
    {
        base.onDispose();

        if (showData.isInBattle)
        {
            DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
            {
                type = UI2BattleType.alterHelperState,
                helperState = EnumSysBattleState.inBattle
            });    
        }
    }
}