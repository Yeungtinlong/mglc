using ShineEngine;

public partial class BoardMonsterData : IShowData
{
}
public partial class BoardMonsterLogic : BaseLogic
{
    public override void onShow()
    {
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        
        // 关闭
        model.closeBtn.onClick.Set(dispose);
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
        model.titleLb.text = GLanguageConfig.getText("benguanguaiwu");
        
        var level = AdventureSystemUtils.curLevelId;
        var monsterIdList = AdventureSystemUtils.getMonsterIdList(level);
        var monsterList = new SList<TmpMonsterItemata>();
        foreach (var monsterId in monsterIdList)
        {
            var monsterConfig = GMonsterConfig.getG(monsterId);
            monsterList.add(new TmpMonsterItemata()
            {
                id = monsterId,
                boss = monsterConfig.boss
            });
        }
        monsterList.sort((o1, o2) =>
        {
            if (o1.boss == o2.boss)
            {
                return o1.id - o2.id;
            }

            return o2.boss - o1.boss;
        });
        
        model.monsterList.itemRenderer = (index, item) =>
        {
            var monsterConfig = GMonsterConfig.getG(monsterList[index].id);
            var itemMonster = item as ItemMonsterInfo;
            itemMonster.iconLoader.url = GModelConfig.getG(monsterConfig.model).icon1;
            itemMonster.nameLb.text = GLanguageConfig.getText(monsterConfig.name);
            itemMonster.descLb.text = GLanguageConfig.getText(monsterConfig.desc);
            if (monsterConfig.boss == 1)
            {
                itemMonster.gType.visible = true;
                itemMonster.typeLb.text = GLanguageConfig.getText("boss");
            }
            else
            {
                itemMonster.gType.visible = false;
            }
        };
        model.monsterList.numItems = monsterList.Count;
        model.monsterList.ResizeToFit();
    }

    public override void onDispose()
    {
        base.onDispose();

        var lastState = BattleManager.instance.battleHandle.stateHelper.lastState;
        DYBattleData.shareData().ui2BattleAction?.Invoke(new UI2BattleParam()
        {
            type = UI2BattleType.alterHelperState,
            helperState = lastState
        }); 
    }
}