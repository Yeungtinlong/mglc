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
        var platformList = GLevelPlatformConfigEx.levelPlatformMap[level];

        var monsterIdList = new SList<int>();
        foreach (var platformConfig in platformList)
        {
            foreach (var waveId in platformConfig.waveid)
            {
                var waveConfig = GLevelWaveConfig.getG(waveId);
                if (!monsterIdList.contains(waveConfig.monster))
                {
                    monsterIdList.add(waveConfig.monster);
                }
            }
        }
        
        model.monsterList.itemRenderer = (index, item) =>
        {
            var monsterConfig = GMonsterConfig.getG(monsterIdList[index]);
            var itemMonster = item as ItemMonsterInfo;
            itemMonster.iconLoader.url = GModelConfig.getG(monsterConfig.model).icon;
            itemMonster.nameLb.text = GLanguageConfig.getText(monsterConfig.name);
            itemMonster.descLb.text = GLanguageConfig.getText(monsterConfig.desc);
            if (monsterConfig.boss == 1)
            {
                itemMonster.typeLb.visible = false;
                itemMonster.typeLb.text = GLanguageConfig.getText("boss");
            }
            else
            {
                itemMonster.typeLb.visible = false;
            }
        };
        model.monsterList.numItems = monsterIdList.Count;
        model.monsterList.ResizeToFit();
    }
}